From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Tue, 25 Jul 2023 22:03:31 +0000
Message-ID: <244252.rc1274163580@nixpkgs.nixlore.dev>
In-Reply-To: <244252.patch.81217587e6cd@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev> <244252.patch.81217587e6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#discussion_r1274163580
X-GitHub-Login: teto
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

is luaOnBuild a common pattern. I found a similar pattern for python, have you just copied that ?
