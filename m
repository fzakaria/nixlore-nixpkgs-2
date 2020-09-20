From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add jdk11 jre and headless jre
Date: Sun, 20 Sep 2020 10:54:22 +0000
Message-ID: <98275.c695773079@nixpkgs.nixlore.dev>
In-Reply-To: <98275@nixpkgs.nixlore.dev>
References: <98275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98275#issuecomment-695773079
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reason to have it is to reduce disk space, right?

Yes, basically. I also like having the `jre.nix` derivation so it's easy for people who want to build a 'minimal image' to generate a JRE containing only the modules they need.

> The jre derivations cost an extra 650 megabytes.

Right, though perhaps many 'end users' would only need to get the JRE, so they would save some space.

> How did you choose the list of modules? (Notably, it excludes javafx.)

That was kind of arbitrary :). I figured javafx is a bit niche.


My main drive here was that I'd like to move away from jdk8 as the default Java version, and I assumed having a 'jre' package available would be a prerequisite. If we feel the advantage (people who only have the jre save space) does not weigh up to the disadvantage (people who have both a jdk and a jre lose space), I would be perfectly happy to just use the jdk as the 'default jre'.
