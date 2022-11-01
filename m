From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 01 Nov 2022 23:16:50 +0000
Message-ID: <196817.rc1010987377@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1000406360@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1000406360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1010987377
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,75 +38,73 @@ let
> [...]
> -    gamemode # programs.gamemode.enable
> +    xdpyinfo
> +    imagemagick
> +    procps
> +
> +    gamescope
>      mangohud
> +    vmtouch

`steam-run` can't exactly be removed, since executing binaries (of Wine) downloaded from the app is an essential feature. It could be replaced by a FHS environment (similar to what Heroic and Lutris do), but that's going to be for another time.

`gamescope`, `mangohud` and `vmtouch` all work regardless if they are installed from `propagatedBuildInputs` or `environment.systemPackages`.
`gamemode` instead works only with `programs.gamemode.enable` (regardless if it's in `propagatedBuildInputs`), which is why it has been removed from here.
