From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6 -> 1.6.1
Date: Thu, 24 Jun 2021 20:25:08 +0000
Message-ID: <128036.rc658258173@nixpkgs.nixlore.dev>
In-Reply-To: <128036@nixpkgs.nixlore.dev>
References: <128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128036#discussion_r658258173
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0ixl45g0m8b75gvbjm3gf5qg0yplspgs0xpm2619wn5sygc47sb1";
>    };
>  
> +  patches = [
> +    # To fix the build with wlroots 0.14.0:
> +    ./wlroots-0_14.patch

Is this patch somewhere upstream? If so, please `fetchpatch` instead of inlining it into nixpkgs.
