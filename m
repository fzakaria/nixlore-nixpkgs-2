From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Sat, 25 Jun 2022 21:10:37 +0000
Message-ID: <178813.r1019350677@nixpkgs.nixlore.dev>
In-Reply-To: <178813@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#pullrequestreview-1019350677
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've also noticed the sheer size of the resulting derivation. There are a lot of IMO unneeded code examples and various binary files, especially ones that target different architectures. We probably shouldn't include pre-compiled libraries for AArch64 when building a derivation for x86_64. Given that the derivation would be used to only execute jprofiler binaries, we probably should just install `bin` directory, omitting `api`, `demo` and etc.  

The bundled launch scripts also appear to be broken for me:
```
No suitable Java Virtual Machine could be found on your system.
The version of the JVM must be at least 11 and at most 17.
Please define INSTALL4J_JAVA_HOME to point to a suitable JVM.
```
Looking at the mess of what are these bundled scripts, the `INSTALL4J_JAVA_HOME_OVERRIDE` could be specified at the top to pass the path to `${jdk.home}`. You could also ditch `wrapProgram` altogether and work with these scripts directly.

You've picked a very complicated package as your first contribution to Nixpkgs :(
