From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Fri, 04 Mar 2022 21:59:11 +0000
Message-ID: <162535.rc819945022@nixpkgs.nixlore.dev>
In-Reply-To: <162535.rc819201236@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.rc819201236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819945022
X-GitHub-Login: ryantm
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

If we know these files are being edited, this cp is probably going to destroy state. If we know they aren't going to be edited, symbolic linking would be better.
