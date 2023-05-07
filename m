From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:34:48 +0000
Message-ID: <230387.rc1186864358@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186864358
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -134,11 +134,23 @@ let
>        inherit (libraries) libunwind;
>      };
>  
> -    lldb = callPackage ./lldb {
> -      inherit llvm_meta;
> -      inherit (darwin) libobjc bootstrap_cmds;
> -      inherit (darwin.apple_sdk.libs) xpc;
> -      inherit (darwin.apple_sdk.frameworks) Foundation Carbon Cocoa;

Changes the override interface of llvmPackages_12.lldb, but probably doesn't matter.
