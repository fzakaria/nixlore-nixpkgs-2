From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 14:40:55 +0000
Message-ID: <209192.rc1085419614@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1085419614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,231 @@
> [...]
> +    # Translation from $out/lib/systemd/system/cockpit-motd.service
> +    # This part basically implements a motd state machine:
> +    # - If cockpit.socket is enabled then /run/cockpit/motd points to /run/cockpit/active.motd
> +    # - If cockpit.socket is disabled then /run/cockpit/motd points to /run/cockpit/inactive.motd
> +    # - As cockpit.socket is disabled by default, /run/cockpit/motd points to /run/cockpit/inactive.motd
> +    # /run/cockpit/active.motd is generated dynamically by cockpit-motd.service
> +    systemd.services."cockpit-motd" = {
> +      path = with pkgs; [ gnused nettools ];

Isn't sed already in the path?
