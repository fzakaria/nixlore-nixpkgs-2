From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:28:42 +0000
Message-ID: <169116.rc927471374@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927471374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -561,6 +520,53 @@ in
> [...]
> +      {
> +        isSystemUser = true;
> +        group = "sshd";
> +        description = "SSH privilege separation user";
> +      };
> +    users.groups.sshd = {};
> +
> +    networking.firewall.allowedTCPPorts = if cfg.openFirewall then cfg.ports else [];

```suggestion
    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.ports;
```
