From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Fri, 04 Mar 2022 23:34:23 +0000
Message-ID: <162535.rc819983591@nixpkgs.nixlore.dev>
In-Reply-To: <162535.rc819201236@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.rc819201236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819983591
X-GitHub-Login: astro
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

Turns out this can be dropped altogether once we no longer explicitly configure a global `--datadir`
