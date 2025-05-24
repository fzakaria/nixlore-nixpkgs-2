From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: use of final: prev: vs self: super:
Date: Sat, 24 May 2025 09:17:09 +0000
Message-ID: <259237.c2906684757@nixpkgs.nixlore.dev>
In-Reply-To: <259237@nixpkgs.nixlore.dev>
References: <259237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259237#issuecomment-2906684757
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a conclusion with more info:

[This change](https://wiki.nixos.org/w/index.php?title=Overlays&diff=prev&oldid=5737) to the wiki modified a quote to the  Nixpkgs manual, specifying that it once said the following. Seems misleading.

> Overlays are Nix functions which accept two arguments, conventionally called `final` and `prev` (formerly also `self` and `super`), and return a set of packages. ... Overlays are similar to other methods for customizing Nixpkgs, in particular the packageOverrides ... Indeed, packageOverrides acts as an overlay with only the `prev` (`super`) argument. It is therefore appropriate for basic use, but overlays are more powerful and easier to distribute.

[This Nix issue](https://github.com/NixOS/nix/issues/5146) suggests that Nix recommends `final` and `prev`.

I also remember reading from somewhere that `self` and `super` are hard to understand for people unfamiliar with functional programming.

Seems that `final` and `prev` is the way to go.
