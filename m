From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:39:27 +0000
Message-ID: <216230.rc1105537180@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105537180
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,143 @@
> [...]
> +        source      = "${mkTemplateFiles config}"
> +        command     = "${config.command}"
> +        destination = "${config.destination}"
> +        perms       = "${config.perms}"
> +      }
> +      '') (mapAttrsToList (k: v: v // { template = k; }) templates));
> +
> +      mkTemplateFiles = config: pkgs.writeText "${config.template}" ''${config.content}'';

these interpolations are no-ops, so this could also be written as:
```suggestion
      mkTemplateFiles = config: pkgs.writeText config.template config.content;
```
