From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 02:24:54 +0000
Message-ID: <109414.rc562336532@nixpkgs.nixlore.dev>
In-Reply-To: <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562336532
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +    ];
> +
> +    systemd.tmpfiles.rules = [ ]
> +      ++ optional (!cfg.insecure && cfg.certFile != null && cfg.keyFile != null)
> +      ''
> +        C '${cfg.dataRootPath}/key.pem' 0700 ${cfg.user} ${cfg.group} - ${cfg.keyFile}
> +        C '${cfg.dataRootPath}/cert.pem' 0700 ${cfg.user} ${cfg.group} - ${cfg.certFile}
> +      ''

For a couple reasons I'll mention below this probably isn't the best way to copy these files. I would suggest doing a copy in `systemd.services.galene.preStart` or `systemd.services.galene.serviceConfig.ExecStart` and prefix the script with a `+` so it has full permissions.

Reasons include:
- `tmpfiles` **only** runs periodically, or after system activation
- if ownershipt of the key and cert are `root` I'm guessing `tmpfiles` will refuse to copy them... but I haven't verified this
