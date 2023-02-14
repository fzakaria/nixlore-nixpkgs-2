From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 20:54:20 +0000
Message-ID: <216230.rc1106360546@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1105537180@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1105537180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1106360546
X-GitHub-Login: tcheronneau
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

Just wanted to be sure I'm not totally fluent in nix yet thanks for confirming.
