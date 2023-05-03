From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice: no steam-run
Date: Wed, 03 May 2023 12:35:17 +0000
Message-ID: <229588.rc1183626596@nixpkgs.nixlore.dev>
In-Reply-To: <229588.patch.ef8d71482ed0@nixpkgs.nixlore.dev>
References: <229588@nixpkgs.nixlore.dev> <229588.patch.ef8d71482ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229588#discussion_r1183626596
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -54,6 +53,10 @@ stdenv.mkDerivation rec {
>      nspr
>      mesa
>      libtiff
> +    udev

Why not put `(lib.getLib udev)` directly into `runtimeDependencies` instead of `patchelf`?
