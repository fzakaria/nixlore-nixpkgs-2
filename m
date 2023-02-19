From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 18:40:35 +0000
Message-ID: <216973.rc1111299410@nixpkgs.nixlore.dev>
In-Reply-To: <216973.rc1111239899@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.rc1111239899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111299410
X-GitHub-Login: Mic92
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

We usually test firefox and thunderbird when we upgrade rustc as both are channel blocker for nixos-unstable. Not sure if they need to be for that in `rustc.passthru.tests` though.
