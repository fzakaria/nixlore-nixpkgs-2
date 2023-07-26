From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Wed, 26 Jul 2023 03:49:20 +0000
Message-ID: <244252.rc1274343225@nixpkgs.nixlore.dev>
In-Reply-To: <244252.rc1274163122@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev> <244252.rc1274163122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#discussion_r1274343225
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -15,22 +16,32 @@
> [...]
> +    busted
> +    luafilesystem
> +    penlight
> +    inspect
> +  ]
> +  );
> +  neovimLuaEnv = lua.withPackages requiredLuaPkgs;
> +  neovimLuaEnvFB = lua.luaOnBuild.withPackages requiredLuaPkgs;

Changed to `neovimLuaEnvOnBuild`
