From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.8.6 -> 3.9.2
Date: Sat, 17 Jun 2023 11:02:53 +0000
Message-ID: <229144.c1595709327@nixpkgs.nixlore.dev>
In-Reply-To: <229144@nixpkgs.nixlore.dev>
References: <229144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229144#issuecomment-1595709327
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: jump to the "What do you want?" section.

I've taken a look at the failing packages.

- `digital`, `exhibitor`, `global-platform-pro`, `java-language-server`, and `jd-cli` just need a checksum change.
- `dbeaver` also needs to be switched to JDK17 in the build phase in addition to the checksum change. It's not building in master either (don't know Nix well enough yet to understand how that can happen in the first place). I put this detail in #238211
- `forge-mtg` I don't understand yet.
- `javaPackages.junit_4_12`, `javaPackages.mavenHello_1_0`, and `javaPackages.mavenHello_1_1` are... _interesting_, which the rest of this comment will be about.

### The meh way

So what most of the Maven-based packages do is the following:
- Make a derivation based on Maven which just builds the project with something like `mvn package`
- The local Maven repository is pointed into the out directory
- Nothing w.r.t. the remote Maven repository is customized, so all the Maven dependencies are pulled from Maven central.
- Sometimes tests are skipped, sometimes they aren't
- Delete all the meta-files from the local Maven repository (e.g. `.lastUpdated`) so that the output is deterministic.
- AFAICT, the hash of this derivation changes when Maven is upgraded, because Maven also puts its plugins into the same local repository.
- From this first derivation, the final package is then built. How exactly this works, differs from package to package. It should be noted, though, that in the later steps, Maven usually runs in offline mode, i.e. all it's dependencies must have been fetched by the first derivation.

You can see this same thing all over the place:
- [digital](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/electronics/digital/default.nix#L49)
- [exhibitor](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/exhibitor/default.nix#L19)
- [global-platform-pro](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/global-platform-pro/default.nix#L23)
- `dbeaver` has extracted this step into [maven-fod.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/java-modules/maven-fod.nix) which is only being used by `dbeaver` and `keycloak`. Weirdly enough, the latter doesn't show up in the list of built packages in this PR.

As somewhat of an involuntary Maven connaisseur, I don't think that this way is correct. Especially since the classpath is usually fudged together with some sort of `find -name "*.jar"`. Maven has dedicated mechanisms for both steps in question:

- [dependency:go-offline](https://maven.apache.org/plugins/maven-dependency-plugin/go-offline-mojo.html)
- and [dependency:build-classpath](https://maven.apache.org/plugins/maven-dependency-plugin/build-classpath-mojo.html)

_However_, this is not the beef I'm here for. I just want to upgrade Maven. I have no problem with just changing a couple of hashes and moving on.

### The golden way

The documentation mostly refers to the mvn2nix way of packaging Maven projects. AFAICT, this is handled in the [build-maven.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-maven.nix) file. I haven't encountered this at all, so either it's not being used or it _just works_. So let's just move on.

### The corpse

There is also [maven-build.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/release/maven-build.nix). This is imported [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/release/default.nix#L17), AFAICT completely unused within nixpkgs, but I'm a Nix noob, so who knows. This is from 2010, btw.

### The middle finger to the maintainers

There is yet another way to build Maven packages in here. I think the motivation is as follows:

Imagine a world where Java is not just used for backends, Minecraft, and those other three GUIs, but is a major player for Desktop applications. In this world, you'd want to package _thousands_ of Maven applications in Nixpkgs. If you were to do this with the approaches above (excluding mvn2nix, I haven't looked into that since it just seems to work), you'd massively duplicate jars all over nix packages, since in every package the dependencies are created as a whole. What a waste of space!

So what if instead, we package all the jars into their own nix packages? This way, we will never duplicate jars over multiple nix packages and all of our _thousands_ of very successful and widely-used Java Desktop Applications use very little space.

I'm being sarcastic, but this idea isn't all that bad. True, it feels very weird that the convergence point here is duplicating Maven central in Nixpgks, but this is very efficient. One would of course need a automated mechanism to implement this, but that sounds like a fun project, tbh :)

Now this (minus the automation AFAICT) is what happened in [java-modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/java-modules). Here, we have a 4th way of building Maven packages: [build-maven-package.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/java-modules/build-maven-package.nix). Here, Maven is [forced into offline mode](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/java-modules/build-maven-package.nix#L28) so that all the dependencies have to come from Nixpgks, and somebody put in the work. I count 577 occurrences of `fetchMaven`.

Now what happens when you upgrade Maven? You need to put every single one of Maven's plugins and every single library that those depend on into Nix as a separate package. I mindlessly started this work yesterday and stopped at 20. It just didn't feel right and I still have no idea how much progress I had made so far.

Ok, so this is hard to maintain, but it's surely worth it, right? Well, as far as I can tell this is currently used for three packages:

- `javaPackages.junit_4_12`
- `javaPackages.mavenHello_1_0`
- and `javaPackages.mavenHello_1_1`.

JUnit 4.12 can literally be pulled from Maven central instead of building it from source, just like it's being done [with JUnit 3](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/java-modules/junit/default.nix#L47). The other two packages are _examples_. This entire, pain-to-maintain mechanism, is - at least within Nixpkgs - _redundant_.

### What do you want?

Like I said, I just want to bump Maven. I'm new to Nix, new here, I want the latest Maven (I'll repeat: involuntary Maven connaisseur). I don't want to start beef.

I'll gladly put in the work for the community, but this fourth way of building Maven projects is a problem. It is a pain to maintain, effectively unused within Nixpkgs, and I cannot imagine anybody using this for their own packages: they'd have to separately package all of their dependencies before they can even build the project. It's from 2016 and all Maven-based packages use a different mechanism.

This is where I need an adult. I see a couple of choices:

1) Tell me to stop rocking the boat and add the >20 new packages. It's fine. I'll suck it up.
2) Remove the 4th way, remove the "Maven hello" (srsly?) packages, and pull JUnit 4.12 directly.
3) Freeze the Maven version for the 4th way so that it won't block updates. Given the slim chance that anybody actually depends on this from their own repository, they can probably migrate to mvn2nix or something if they ever need a newer Maven.

Sorry if this has been discussed somewhere else already. Thanks for reading. Also shoutout to @overheadhunter, long time no see. Good to see the `cryptomator` package here. It was one of the ones that worked right away :)
