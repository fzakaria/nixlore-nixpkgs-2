From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:33:44 +0000
Message-ID: <230387.rc1186864203@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186864203
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -134,11 +134,23 @@ let
> [...]
> -      inherit (darwin) libobjc bootstrap_cmds;
> -      inherit (darwin.apple_sdk.libs) xpc;
> -      inherit (darwin.apple_sdk.frameworks) Foundation Carbon Cocoa;
> +    lldb = callPackage ../common/lldb.nix {
> +      src = fetch "lldb" "0g3pj1m3chafavpr35r9fynm85y2hdyla6klj0h28khxs2613i78";
> +      patches =
> +        let
> +          resourceDirPatch = callPackage ({ runCommand, libclang }: (runCommand "resource-dir.patch"

(May be nice to use substituteAll for this in the future, but can be a different PR.)
