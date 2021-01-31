From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sql-nvim: Set a default libsqlite3.so
Date: Sun, 31 Jan 2021 23:35:50 +0000
Message-ID: <111414.rc567503044@nixpkgs.nixlore.dev>
In-Reply-To: <111414.rc567430194@nixpkgs.nixlore.dev>
References: <111414@nixpkgs.nixlore.dev> <111414.rc567430194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111414#discussion_r567503044
X-GitHub-Login: SuperSandro2000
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

fixup is usually used for fixing rpaths in binaries or similar. It does not make any difference here but code changes are usually done in patch.
