From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-viewer: migrate to libsoup_3
Date: Mon, 14 Nov 2022 03:20:13 +0000
Message-ID: <201098.rc1021043390@nixpkgs.nixlore.dev>
In-Reply-To: <201098.patch.e3f1ba45e276@nixpkgs.nixlore.dev>
References: <201098@nixpkgs.nixlore.dev> <201098.patch.e3f1ba45e276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201098#discussion_r1021043390
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -36,9 +35,11 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [
>      glib
> -    librest
> +    librest_1_0
>    ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error";

Is this a substitute for the now-removed patch, or something else?
