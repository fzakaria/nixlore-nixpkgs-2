From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:20:04 +0000
Message-ID: <242084.rc1900924381@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900924381
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +489,37 @@ in
> [...]
> +      serviceConfig.User = cfg.user;
> +      script = ''
> +        set -e
> +        cd ${cfg.dataDir}
> +        echo "Running pre script ..."
> +        ${cfg.exporter.postScript}
> +
> +        echo "Exporting documents ..."

Nit: Scheduled service scripts logging stuff when nothing interesting is happening is a little pet peeve of mine. Systemd will already tell you that the service ran successfully.
