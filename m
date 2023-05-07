From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:36:47 +0000
Message-ID: <230387.rc1186864589@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186864589
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
> @@ -134,11 +134,22 @@ let
> [...]
> +            substitute '${./lldb/resource-dir.patch}' "$out" --subst-var clangLibDir
> +          '')) { };
> +        in
> +        [
> +          ./lldb/procfs.patch
> +          resourceDirPatch
> +          ./lldb/gnu-install-dirs.patch
> +        ];

What about `./cpu_subtype_arm64e_replacement.patch`?
