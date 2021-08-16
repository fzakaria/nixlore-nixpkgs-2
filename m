From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: update version + bugfixes
Date: Mon, 16 Aug 2021 16:11:16 +0000
Message-ID: <134289.rc689671906@nixpkgs.nixlore.dev>
In-Reply-To: <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev> <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289#discussion_r689671906
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -52,7 +52,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      gst-python
>      liblarch
> -  ] ++ [ steam-run-native ];
> +    patool
> +  ] ++ [
> +    steam-run-native
> +    xdg-utils
> +    pciutils

Played around with bottles a bit and seems like it also wants `cabextract` and `wineWowPackages.minimal`(or maybe more) for some operations.

`cabextract` is needed to install wants using the dependencies menu.
The wine packages are needed when switching dxvk or vkd3d in a bottle.

Would be good to add them here.
