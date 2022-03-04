From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Fri, 04 Mar 2022 01:40:40 +0000
Message-ID: <162535.rc819201236@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819201236
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      ];
> +      wants = [ "dbus.service" ];
> +      requires = [ "corosync.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +          cp -srf ${cfg.package}/var/lib/pacemaker/* /var/lib/pacemaker/
> +        '';

Please keep spacing consistent: 2 spaces per level of indentation.

Without looking at the contents of `${cfg.package}/var/lib/pacemaker` I'll ask: this doesn't cause any issues when run multiple times, does it?
