From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix build with clang 16 and on x86_64-darwin
Date: Wed, 26 Jul 2023 00:54:08 +0000
Message-ID: <245452.rc1274255252@nixpkgs.nixlore.dev>
In-Reply-To: <245452.rc1274182288@nixpkgs.nixlore.dev>
References: <245452@nixpkgs.nixlore.dev> <245452.rc1274182288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245452#discussion_r1274255252
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -82,7 +82,20 @@ let
> [...]
> -in stdenv.mkDerivation (finalAttrs: {
> +
> +  overrideSDK = platform: version:
> +    platform // lib.optionalAttrs (platform ? darwinMinVersion) {
> +      darwinMinVersion = version;
> +    };
> +
> +  stdenv' = if !(swiftSupport && stdenv.isDarwin && stdenv.isx86_64)

I did that to put the trivial branch first, but I can switch it to the general code style.
