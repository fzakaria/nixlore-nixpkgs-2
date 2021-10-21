From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: explicitly disable parallel building
Date: Thu, 21 Oct 2021 20:33:03 +0000
Message-ID: <142384.rc734025715@nixpkgs.nixlore.dev>
In-Reply-To: <142384.rc733474229@nixpkgs.nixlore.dev>
References: <142384@nixpkgs.nixlore.dev> <142384.rc733474229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142384#discussion_r734025715
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vde2/default.nix b/pkgs/tools/networking/vde2/default.nix
> @@ -34,6 +34,13 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> +  # Disable parallel build as it fails as:
> +  #   make: *** No rule to make target '../../src/lib/libvdemgmt.la',
> +  #    needed by 'libvdesnmp.la'.  Stop.
> +  # Next release should address it with
> +  #     https://github.com/virtualsquare/vde-2/commit/7dd9ed46d5dca125ca45d679ac9f3acbfb0f9300.patch

I spent ~10 minutes trying to backport it and failed. The change seems to rely on presence of new libraries added since last release.
