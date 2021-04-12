From: "axb21" <axb21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Mon, 12 Apr 2021 13:27:53 +0000
Message-ID: <93327.c817811473@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-817811473
X-GitHub-Login: axb21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is a naive question but: how does `nix-env -q` do it, and why is that not a satisficing solution?

When I run that command on my machine, I see:

```
me@machine:~$ nix-env -q
coursier-2.0.16
joe-4.6
nix-2.3.10
openjdk-15.0.1-ga-jre
sbt-1.4.9
scala-2.13.5
```

i.e., packages with the sorts of version numbers you expect to see for those packages. If those version numbers "violate the nix philosophy" (lol, come on), why are they being displayed by one of the workhorse tools of nix? Why is there so much angst and tribulation about finding these numbers and using them to control which packages are installed, when `nix-env` is supplying them? Why is it not possible for me to express, using nix, "hey, I know you really want to install `scala-2.13.5` for some reason, but I prefer `scala-2.12.11`" without forcing me to search around for hashes that nobody but a computer wants to know about? Humans should not be doing things, like searching for and copy-pasting hash strings, that computers are much better, faster, and more reliable at doing.

This is such a common and important use case it's remarkable it hasn't been addressed somehow.  How does `nix-env -q` do it?
