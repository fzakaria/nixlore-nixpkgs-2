From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 22:54:55 +0000
Message-ID: <209192.rc1064215816@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042696@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064215816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +      };
> +      socketConfig = {
> +        ListenStream=cfg.port;
> +        ExecStartPost= [
> +          "-${cfg.package}/share/cockpit/motd/update-motd \"\" localhost"
> +          "-${pkgs.coreutils}/bin/ln -snf active.motd /run/cockpit/motd"
> +        ];
> +        ExecStopPost="-${pkgs.coreutils}/bin/ln -snf inactive.motd /run/cockpit/motd";

It only changes /run/cockpit/active.motd

active.motd is a file
inactive.motd is a symlink to a immutable file in the nix store
