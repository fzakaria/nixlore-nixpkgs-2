From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: use llvmPackages_latest
Date: Sun, 14 Feb 2021 22:43:46 +0000
Message-ID: <113154.rc575876381@nixpkgs.nixlore.dev>
In-Reply-To: <113154.rc575867016@nixpkgs.nixlore.dev>
References: <113154@nixpkgs.nixlore.dev> <113154.rc575867016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113154#discussion_r575876381
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12026,8 +12026,7 @@ in
>    cpplint = callPackage ../development/tools/analysis/cpplint { };
>  
>    ccls = callPackage ../development/tools/misc/ccls {
> -    llvmPackages = llvmPackages_8;
> -    stdenv = llvmPackages_8.stdenv;

Yep it looks like it. Clang 7.1.0 is used by default for macOS's stdenv, before that commit Clang 5.0.2 was being used: https://github.com/NixOS/nixpkgs/pull/56744/commits/ae1e940cc0c4767adba1ea8f4a25bda569be26c5. I used [OSX-KVM](https://github.com/kholia/OSX-KVM) to test the build.
