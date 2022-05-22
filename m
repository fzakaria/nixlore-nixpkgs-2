From: "tssm" <tssm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Pass CoreServices when building on darwin
Date: Sun, 22 May 2022 07:28:07 +0000
Message-ID: <173918.rc878810058@nixpkgs.nixlore.dev>
In-Reply-To: <173918.rc878776074@nixpkgs.nixlore.dev>
References: <173918@nixpkgs.nixlore.dev> <173918.rc878776074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173918#discussion_r878810058
X-GitHub-Login: tssm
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

Sorry about that, I amended the commit, hopefully that's what I was supposed to do.

I'm reading the documentation of `optional` and I don't understand why it worked locally without the change. Anyway, I tried again with `optionals` and it still builds
