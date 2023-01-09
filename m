From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Mon, 09 Jan 2023 00:25:43 +0000
Message-ID: <209192.rc1064227391@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042734@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064227391
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +    environment.etc."cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
> +
> +    # units are in reverse sort order if you ls $out/lib/systemd/system
> +    # all these units are basically verbatim translated from upstream
> +
> +    # Translation from $out/lib/systemd/system/systemd-cockpithttps.slice

How?
