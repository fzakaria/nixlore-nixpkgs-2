From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: replace name with pname&version
Date: Tue, 22 Mar 2022 18:40:20 +0000
Message-ID: <165275.c1075496365@nixpkgs.nixlore.dev>
In-Reply-To: <165275@nixpkgs.nixlore.dev>
References: <165275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165275#issuecomment-1075496365
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i don't know what this means.

I tried to build just a single package as example, but even that fails. It looks like this change breaks every package, but from my understanding, the change should not change the result.

`nixpkgs-review pr 165275 -P baobab`

This lists packages as broken as you see in the comment above.

Then it tries to download the drv and packages from cache.nixos.org and shows this message for every package:

```
error: build log of '/nix/store/n5kk232nwjagj0zfa51dcwri38w1lnk7-Sylk-3.0.1.drv' is not available
error: build log of '/nix/store/s5zdkic6dk3i1h60ficj17kr77ayhb8i-Sylk-3.0.1' is not available
error: build log of '/nix/store/drg7anlx3w2276aidaz31n8hydbrni6p-abiword-3.0.5.drv' is not available
error: build log of '/nix/store/cf61wnn5i1wl2rr3i8w2024l4cxnkad9-abiword-3.0.5' is not available
error: build log of '/nix/store/iqknhkajg9nwkpcaprmvlwqslrqj577v-adapta-gtk-theme-3.95.0.11.drv' is not available
error: build log of '/nix/store/2x2ixmn0iqyx011hc5g8461prl7kk2s5-adapta-gtk-theme-3.95.0.11' is not available
error: build log of '/nix/store/rg44qggkjcj3jsm0g50rdywgg1ppf6xa-Ajour-1.3.2.drv' is not available
error: build log of '/nix/store/6xbz0jrp4hkvc8lyxfs72xfxylkfylsg-Ajour-1.3.2' is not available
...
```

After that it builds the shell:

`$ nix-shell /home/davidak/.cache/nixpkgs-review/pr-165275-2/shell.nix`

```
{ pkgs ? import ./nixpkgs { system = "x86_64-linux"; } }:
with pkgs;
let
  paths = [

  ];
  env = buildEnv {
    name = "env";
    inherit paths;
    ignoreCollisions = true;
  };
in stdenv.mkDerivation rec {
  name = "review-shell";
  preferLocalBuild = true;
  allowSubstitutes = false;
  buildInputs = if builtins.length paths > 50 then [ env ] else paths;
  unpackPhase = ":";
  installPhase = "touch $out";
}
```

I end up in an empty shell. There is not even a `result` directory.

So i'm not sure if we should merge this. @Stunkymonkey do you know what's going on here?
