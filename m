From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.lldb: use substituteAll
Date: Wed, 06 Sep 2023 03:48:04 +0000
Message-ID: <253533.rc1316681195@nixpkgs.nixlore.dev>
In-Reply-To: <253533.patch.d7d68a1a04b8@nixpkgs.nixlore.dev>
References: <253533@nixpkgs.nixlore.dev> <253533.patch.d7d68a1a04b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253533#discussion_r1316681195
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
> @@ -184,11 +184,28 @@ in let
> [...]
> +              {
> +                src = ./lldb/resource-dir.patch;
> +                clangLibDir = "${libclang.lib}/lib";
> +              })
> +            { };
> +        in
> +        [
> +          ./lldb/procfs.patch # FIXME: do we need this?

This is commented for llvm 16, git still uses 15
