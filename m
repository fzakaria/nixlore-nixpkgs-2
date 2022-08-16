From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 13:06:54 +0000
Message-ID: <161805.rc946754691@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r946754691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -0,0 +1,784 @@
> [...]
> +      ];
> +
> +      preStart = ''
> +        if [ ! -s ${escapeShellArg cfg.secretKeyFile} ]; then
> +          ${pkgs.openssl}/bin/openssl rand -hex 32 > ${escapeShellArg cfg.secretKeyFile}
> +        fi
> +        if [ ! -s ${escapeShellArg cfg.utilsSecretFile} ]; then
> +          ${pkgs.openssl}/bin/openssl rand -hex 32 > ${escapeShellArg cfg.utilsSecretFile}

Adding this to path would be a bit cleaner.
