From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 29 Jun 2022 14:55:54 +0000
Message-ID: <153665.rc909959387@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc909088138@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc909088138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r909959387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -57,112 +64,63 @@ stdenv.mkDerivation rec {
> [...]
> -  dontStrip = true;
> -  dontPatchELF = true;
> -
>    meta = with lib; {
>      description = "Parallels Tools for Linux guests";
>      homepage = "https://parallels.com";
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];

This is mainly for hydra to not start build which are known to not work on aarch64. Even listing i686 is already very verbose and it is fine to just use linux.
