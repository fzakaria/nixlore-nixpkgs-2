From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligjpeg-turbo: v7 and 8 abi compatibility
Date: Wed, 09 Jun 2021 17:14:55 +0000
Message-ID: <126383.rc648512956@nixpkgs.nixlore.dev>
In-Reply-To: <126383.rc648509373@nixpkgs.nixlore.dev>
References: <126383@nixpkgs.nixlore.dev> <126383.rc648509373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126383#discussion_r648512956
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -1,6 +1,12 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, nasm
>  , openjdk
>  , enableJava ? false # whether to build the java wrapper
> +, enableJpeg7 ? false # whether to build libjpeg.so.7
> +, enableJpeg8 ? false # whether to build libjpeg.so.8

I just checked it; looks like the higher version "wins" for `enableJpeg7 = true; enableJpeg8 = true;`:

```
$ ls -lah $(nix-build --no-link --expr '((import ./. {}).libjpeg_turbo.override { enableJpeg7 = true; enableJpeg8 = true; }).out')/lib
total 617K
dr-xr-xr-x 2 root root    8 Jan  1  1970 .
dr-xr-xr-x 3 root root    3 Jan  1  1970 ..
lrwxrwxrwx 1 root root   12 Jan  1  1970 libjpeg.so -> libjpeg.so.8
lrwxrwxrwx 1 root root   16 Jan  1  1970 libjpeg.so.8 -> libjpeg.so.8.2.2
-r-xr-xr-x 1 root root 727K Jan  1  1970 libjpeg.so.8.2.2
lrwxrwxrwx 1 root root   17 Jan  1  1970 libturbojpeg.so -> libturbojpeg.so.0
lrwxrwxrwx 1 root root   21 Jan  1  1970 libturbojpeg.so.0 -> libturbojpeg.so.0.2.0
-r-xr-xr-x 1 root root 797K Jan  1  1970 libturbojpeg.so.0.2.0
```

Please add that to the comments, looks good otherwise.
