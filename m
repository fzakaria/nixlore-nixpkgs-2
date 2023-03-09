From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 09:19:03 +0000
Message-ID: <216245.rc1130700179@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130700179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,60 @@
> [...]
> +      ];
> +      after = wantedBy ++ [ "dev-${cfg.device}.device" ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/linux-enable-ir-emitter 0755 root root - -"
> +    ];
> +    environment.etc."linux-enable-ir-emitter".source = "/var/lib/linux-enable-ir-emitter";

Ugh, ideally upstream would use `/var/lib` for mutable data and treat etc as the domain of system admin. Maybe open an issue.
