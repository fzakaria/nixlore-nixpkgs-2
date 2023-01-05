From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Thu, 05 Jan 2023 01:05:48 +0000
Message-ID: <209111.rc1062009013@nixpkgs.nixlore.dev>
In-Reply-To: <209111.rc1062000770@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.rc1062000770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1062009013
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -33,8 +34,7 @@ stdenv.mkDerivation rec {
>    postFixup =
>      let
>        optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
> -    in
> -    ''
> +    in lib.optionalString (!stdenv.hostPlatform.isStatic) ''

This is not about systemd, it is about static linking. Static linking => no shared libraries => no patchelf. You may choose to build without systemd, but with lm_sensors on dynamic system, at which point readelf _should_ be called.
