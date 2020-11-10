From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: fix static build
Date: Tue, 10 Nov 2020 11:01:41 +0000
Message-ID: <103284.rc520475385@nixpkgs.nixlore.dev>
In-Reply-To: <103284.patch.03c548261f4a@nixpkgs.nixlore.dev>
References: <103284@nixpkgs.nixlore.dev> <103284.patch.03c548261f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103284#discussion_r520475385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
> @@ -41,10 +43,12 @@ stdenv.mkDerivation rec {
>        --replace 'man_prefix=$(prefix)' "man_prefix=$doc"
>    '';
>  
> -  installFlags = [ "RAISE_SETFCAP=no" ];
> +  patches = lib.optional static ./no-shared-lib.patch;

`patches` should ideally go after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
