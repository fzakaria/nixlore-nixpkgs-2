From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 07 Jul 2023 15:42:35 +0000
Message-ID: <242084.rc1256028975@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1256028975
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -378,5 +418,33 @@ in
> [...]
> +      serviceConfig.User = cfg.user;
> +      script = ''
> +      set -e
> +      cd ${cfg.dataDir}
> +      echo "Exporting documents ..."
> +      ./paperless-manage document_exporter ${cfg.backup.directory}  --no-progress-bar --no-color ${cfg.backup.options}
> +      echo "Running post script ..."
> +      ${cfg.backup.postScript}

This should be indented with 2 spaces.
