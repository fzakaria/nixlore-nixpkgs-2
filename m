From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sql-nvim: Set a default libsqlite3.so
Date: Sun, 31 Jan 2021 19:41:35 +0000
Message-ID: <111414.rc567473618@nixpkgs.nixlore.dev>
In-Reply-To: <111414.rc567430194@nixpkgs.nixlore.dev>
References: <111414@nixpkgs.nixlore.dev> <111414.rc567430194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111414#discussion_r567473618
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -287,8 +287,11 @@ self: super: {
>    });
>  
>    sql-nvim = super.sql-nvim.overrideAttrs(old: {
> -    buildInputs = [ sqlite ];
> -  });
> +    preFixup = ''

@SuperSandro2000 thanks for reviewing. I don't mind to do the change, the output will the same. But can you explain the reason for it? I thought that we should use the fixup phase for nix-specific post-processing actions, like in this case, setting the correct path to a .so file in the nix store.
