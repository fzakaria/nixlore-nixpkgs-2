From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Wed, 04 Jan 2023 21:55:07 +0000
Message-ID: <209086.rc1061916637@nixpkgs.nixlore.dev>
In-Reply-To: <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev> <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#discussion_r1061916637
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -80,170 +21,50 @@
> [...]
> -stdenv.mkDerivation rec {
> -  pname = "${optionalString onlyLibVLC "lib"}vlc";
>    version = "3.0.18";
>  
> -  src = fetchurl {
> -    url = "http://get.videolan.org/vlc/${version}/vlc-${version}.tar.xz";
> -    sha256 = "sha256-VwlEOcNl2KqLm0H6MIDMDu8r7+YCW7XO9yKszGJa7ew=";
> +  srcs = rec {

`srcs` and `meta` should be declared separately for the two derivations: otherwise, `linux.nix` would still be evaluable on darwin, and thus ibtool errors.
