From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Pass CoreServices when building on darwin
Date: Sun, 22 May 2022 00:38:14 +0000
Message-ID: <173918.rc878776074@nixpkgs.nixlore.dev>
In-Reply-To: <173918.patch.f7e2353e0b03@nixpkgs.nixlore.dev>
References: <173918@nixpkgs.nixlore.dev> <173918.patch.f7e2353e0b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173918#discussion_r878776074
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -60,7 +61,7 @@ in
>        neovimLuaEnv
>        tree-sitter
>        unibilium
> -    ] ++ optional stdenv.isDarwin libiconv
> +    ] ++ optional stdenv.isDarwin [ libiconv CoreServices ]

Should be `optionals`
