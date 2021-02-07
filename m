From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb: backport bugfix for 1.0.24
Date: Sun, 07 Feb 2021 11:15:27 +0000
Message-ID: <112194.rc571599684@nixpkgs.nixlore.dev>
In-Reply-To: <112194.patch.6340e720fca3@nixpkgs.nixlore.dev>
References: <112194@nixpkgs.nixlore.dev> <112194.patch.6340e720fca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112194#discussion_r571599684
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -22,6 +23,13 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  patches = [ (fetchpatch {
> +    # https://bugs.archlinux.org/task/69121
> +    url = https://github.com/libusb/libusb/commit/f6d2cb561402c3b6d3627c0eb89e009b503d9067.patch;

URLs should be quoted: 
```suggestion
    url = "https://github.com/libusb/libusb/commit/f6d2cb561402c3b6d3627c0eb89e009b503d9067.patch";
```
