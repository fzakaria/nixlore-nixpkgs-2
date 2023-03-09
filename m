From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 06:21:59 +0000
Message-ID: <216245.rc1130534773@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130534773
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,59 @@
> [...]
> +        "suspend-then-hibernate.target"
> +      ];
> +      after = wantedBy ++ [ "dev-${cfg.device}.device" ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /etc/linux-enable-ir-emitter 0755 root root - -"
> +    ];

that will leave the directory behind forever if the service is disabled again and (if the service writes into here at all) break for folks [wiping their `/etc` on boot](https://nixos.wiki/wiki/Impermanence), which is not quite ideal. is a symlink to `/var/empty` or a service `StateDirectory` enough?
```suggestion
    environment.etc."linux-enable-ir-emitter".target = "/var/empty"; # or "/var/lib/linux-enable-ir-emitter"
```
if not it
