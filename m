From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sun, 13 Aug 2023 14:04:39 +0000
Message-ID: <248762.rc1292796636@nixpkgs.nixlore.dev>
In-Reply-To: <248762.r1575833677@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev> <248762.r1575833677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#discussion_r1292796636
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -960,6 +960,34 @@ self: super: {
> [...]
> +    in
> +    {
> +      dependencies = with self; [ plenary-nvim ];
> +      postInstall = ''
> +        mkdir -p $out/target/debug
> +        ln -s ${vim-graphical-preview-rust}/{bin,lib}/* $out/target/debug
> +      '';
> +    });

please don't just copy from sg-nvim and actually try to build it, vim-graphical-preview seems to have a different set of dependencies
