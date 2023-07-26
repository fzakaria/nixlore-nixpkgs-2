From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Wed, 26 Jul 2023 03:45:49 +0000
Message-ID: <244252.rc1274341825@nixpkgs.nixlore.dev>
In-Reply-To: <244252.rc1274163580@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev> <244252.rc1274163580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#discussion_r1274341825
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -15,22 +16,32 @@
> [...]
> +    inspect
> +  ]
> +  );
> +  neovimLuaEnv = lua.withPackages requiredLuaPkgs;
> +  neovimLuaEnvFB = lua.luaOnBuild.withPackages requiredLuaPkgs;
>    codegenLua =
> -    if lua.pkgs.isLuaJIT
> +    if lua.luaOnBuild.pkgs.isLuaJIT

I copied the pattern from python when I fixed splicing for `lua.pkgs`
https://github.com/nixos/nixpkgs/commit/39571bd6fa6d558c45d67e91333a3cfda645b738

xOnBuild is a useful pattern for packages which have a pkgs because if someone overrides `lua` the `luaOnBuild` will be overriden too.
