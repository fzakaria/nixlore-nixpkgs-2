From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 31 Mar 2021 17:04:47 +0000
Message-ID: <116074.rc605071681@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc605054591@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc605054591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605071681
X-GitHub-Login: talyz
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

Well, this applies specifically to Google's zlib fork. It's fixed in a newer version of it ([here](https://chromium.googlesource.com/chromium/src/third_party/zlib/+/f87c8e28893b1eb7cacf8043200f8daaef21a680%5E%21/#F0)), so going to an even newer version of `v8` would likely deprecate this patch.

I tried going to the latest version of `v8` available, but ran into other build errors, so since upgrading `v8` wasn't really the main intention of the PR, I settled for this one to save time.
