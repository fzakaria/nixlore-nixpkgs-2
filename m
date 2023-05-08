From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Mon, 08 May 2023 14:14:40 +0000
Message-ID: <230387.rc1187500872@nixpkgs.nixlore.dev>
In-Reply-To: <230387.rc1186864203@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.rc1186864203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1187500872
X-GitHub-Login: Artturin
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

It'll cause a hash change

```nix
          (callPackage
            ({ substituteAll, libclang }: substituteAll
              {
                src = ./lldb/resource-dir.patch;
                clangLibDir = "${libclang.lib}/lib";
              })
            { })
```
