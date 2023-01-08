From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 19:32:55 +0000
Message-ID: <209192.rc1064191672@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042649@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064191672
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +          "-${cfg.package}/share/cockpit/motd/update-motd \"\" localhost"
> +          "-${pkgs.coreutils}/bin/ln -snf active.motd /run/cockpit/motd"
> +        ];
> +        ExecStopPost="-${pkgs.coreutils}/bin/ln -snf inactive.motd /run/cockpit/motd";
> +      };
> +      wantedBy = [ "sockets.target" ];
> +    };
> +    # Translation from $out/lib/systemd/system/cockpit.service

Easier to monkey patch if needed

(I already had a problem that I needed to monkey patch a unit)
