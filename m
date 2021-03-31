From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 31 Mar 2021 16:40:21 +0000
Message-ID: <116074.rc605054591@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.30cae53dbb1d@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.30cae53dbb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605054591
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -39,29 +39,31 @@ let
> [...]
>  
>    patches = [
> -    (fetchpatch {
> -      url = "https://raw.githubusercontent.com/RPi-Distro/chromium-browser/master/debian/patches/revert-Xclang-instcombine-lower-dbg-declare.patch";
> -      sha256 = "02hczcg43m36q8j1kv5j3hq9czj9niiil9w13w22vzv2f3c67dvn";
> -    })
>      ./darwin.patch
> +    ./gcc_arm.patch  # Fix building zlib with gcc on aarch64, from https://gist.github.com/Adenilson/d973b6fd96c7709d33ddf08cf1dcb149

Is this tracked upstream?

Edit: Just had a look at how upstream manage the community contributions... Looks like I've been overly naive once again.
