From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Handle template overrides
Date: Tue, 09 Mar 2021 15:44:56 +0000
Message-ID: <115549.rc590485559@nixpkgs.nixlore.dev>
In-Reply-To: <115549.patch.e3b90b6ccc4c@nixpkgs.nixlore.dev>
References: <115549@nixpkgs.nixlore.dev> <115549.patch.e3b90b6ccc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115549#discussion_r590485559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
> @@ -182,7 +182,15 @@ in rec {
>        # upstream unit.
>        for i in ${toString (mapAttrsToList (n: v: v.unit) units)}; do
>          fn=$(basename $i/*)
> -        if [ -e $out/$fn ]; then
> +        case $fn in
> +          *@?*.service)
> +            ofn="''${fn%@*.service}@.service"

I think a short precise comment wouldn't hurt here.
