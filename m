From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Fri, 06 Jan 2023 06:56:48 +0000
Message-ID: <209111.rc1063183086@nixpkgs.nixlore.dev>
In-Reply-To: <209111.rc1062000770@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.rc1062000770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1063183086
X-GitHub-Login: r-burns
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

Well if you build without systemd, but with lm_sensors on dynamic system, you'd need to patchelf libsensors but not libsystemd, right? So I think you still need to make the first patchelf command conditional on `!isStatic` but the second one conditional on `systemdSupport`.
