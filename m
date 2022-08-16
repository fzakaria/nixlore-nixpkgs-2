From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbt pkg does not use prescribed JDK instance
Date: Tue, 16 Aug 2022 08:51:52 +0000
Message-ID: <186913.c1216336069@nixpkgs.nixlore.dev>
In-Reply-To: <186913@nixpkgs.nixlore.dev>
References: <186913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186913#issuecomment-1216336069
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @davesmith00000 👋🏽 

I think this is one of the quirks that's classified as "it's a feature, not a bug" :)  Every Nix package is required to declare all its dependencies. In the case of `sbt`, it [needs to declare](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/sbt/default.nix#L19) the `jre / jdk` in order to make a derivation, it doesn't care about global packages or global environment variables.

This can be easily overridden, though. Just need to override a `pkgs.jre = yourJdk`, and `sbt` will pick it up.

For instance, in `tyrian`, I think it will suffice to add a `jre` overlay to point to the desired JDK package, right [here](https://github.com/PurpleKingdomGames/tyrian/blob/main/flake.nix#L21).

```nix
{
overlays = [
  (f: p: { jre = p.jdk17_headless; } ) 
  (f: p: { mill = p.mill.override { jre = p.jdk17_headless; }; })
 ];
}
```

Happy to help with any specific shell :)
