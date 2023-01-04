From: "willemml" <willemml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Wed, 04 Jan 2023 23:51:50 +0000
Message-ID: <209086.rc1061977604@nixpkgs.nixlore.dev>
In-Reply-To: <209086.rc1061916637@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev> <209086.rc1061916637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#discussion_r1061977604
X-GitHub-Login: willemml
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

Do I have to declare the entirety of meta separately? Or can I declare it once and then append the platforms field?

I've now declared srcs separately and the platforms for meta (but not descriptions, and etc) separately but I still get the same ibtool error.
