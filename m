From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 22:24:26 +0000
Message-ID: <216973.rc1111333217@nixpkgs.nixlore.dev>
In-Reply-To: <216973.rc1111239899@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.rc1111239899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111333217
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -204,7 +206,9 @@ in stdenv.mkDerivation rec {
>    passthru = {
>      llvm = llvmShared;
>      inherit llvmPackages;
> -    tests = { inherit fd; } // lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit firefox thunderbird; };
> +    tests = {
> +      inherit fd ripgrep wezterm;

> Do you build all of these when testing a bump? 

Yes, I try to.

> Because OfBorg certainly doesn't

Didn't add it for ofborg, it's a convenience so people can `nix-build -A rustc.tests` instead of reading (or not reading) this:

https://github.com/NixOS/nixpkgs/blob/2590b99640bda4c1e84da440b56031a9f48d8578/pkgs/development/compilers/rust/1_67.nix#L3-L4

https://github.com/NixOS/nixpkgs/blob/2590b99640bda4c1e84da440b56031a9f48d8578/pkgs/development/compilers/rust/1_67.nix#L10
