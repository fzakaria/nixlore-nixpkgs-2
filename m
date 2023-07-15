From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: add openFirewall option
Date: Sat, 15 Jul 2023 17:30:59 +0000
Message-ID: <243366.rc1264507028@nixpkgs.nixlore.dev>
In-Reply-To: <243366.patch.d237a7318c36@nixpkgs.nixlore.dev>
References: <243366@nixpkgs.nixlore.dev> <243366.patch.d237a7318c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243366#discussion_r1264507028
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
> @@ -120,5 +120,8 @@ in {
>          SystemCallFilter = "~@cpu-emulation @debug @mount @obsolete @privileged @resources";
>        };
>      };
> +
> +    networking.firewall.allowedTCPPorts = optionals cfg.openFirewall [ 5357 ];
> +    networking.firewall.allowedUDPPorts = optionals cfg.openFirewall [ 3702 ];

Nit

```suggestion
    networking.firewall = mkIf cfg.openFirewall {
      allowedTCPPorts = [ 5357 ];
      allowedUDPPorts = [ 3702 ];
    };
```
