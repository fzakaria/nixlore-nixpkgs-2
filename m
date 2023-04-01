From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 06:25:58 +0000
Message-ID: <224042.rc1155065754@nixpkgs.nixlore.dev>
In-Reply-To: <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev> <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155065754
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
> @@ -35,7 +38,14 @@ stdenv.mkDerivation rec {
>      librime
>    ];
>  
> -  patches = [ ./fcitx5-rime-with-nix-env-variable.patch ];
> +  rimeDataDrv = symlinkJoin {
> +    name = "ibus-rime-data";

Is this a typo? Why ibus-rime-data appeared in fcitx5-rime?
