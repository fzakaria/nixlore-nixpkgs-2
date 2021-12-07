From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Tue, 07 Dec 2021 07:37:51 +0000
Message-ID: <148948.rc763709540@nixpkgs.nixlore.dev>
In-Reply-To: <148948.rc763373061@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.rc763373061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r763709540
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -24,12 +24,14 @@ stdenv.mkDerivation rec {
>      substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
>    '';
>  
> -  NIX_LDFLAGS = "-lgcc_s";
> +  NIX_LDFLAGS = lib.optionalString (!stdenv.targetPlatform.isStatic) "-lgcc_s";

Added a variant of that
