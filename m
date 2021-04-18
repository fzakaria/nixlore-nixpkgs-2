From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Sun, 18 Apr 2021 17:49:36 +0000
Message-ID: <119816.rc615431722@nixpkgs.nixlore.dev>
In-Reply-To: <119816.patch.f36aca9e821a@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev> <119816.patch.f36aca9e821a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#discussion_r615431722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -1,48 +1,97 @@
> [...]
> +      ++ lib.optional withIcons [ "O_ICONS=1" ]
> +      ++ lib.optional withNerdIcons [ "O_NERD=1" ];
> +
> +    # shell completions
> +    postInstall = ''
> +      install -Dm555 misc/auto-completion/bash/nnn-completion.bash $out/share/bash-completion/completions/nnn.bash
> +      install -Dm555 misc/auto-completion/zsh/_nnn -t $out/share/zsh/site-functions
> +      install -Dm555 misc/auto-completion/fish/nnn.fish -t $out/share/fish/vendor_completions.d

This could be changed to installShellCompletion.
