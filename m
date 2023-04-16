From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sun, 16 Apr 2023 16:03:21 +0000
Message-ID: <216230.rc1167969298@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1167969298
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,145 @@
> [...]
> +                  source      = "${pkgs.writeText template config.content}"
> +                  ${optionalString (config.command != null)
> +                  "command     = \"${config.command}\""}
> +                  destination = "${config.destination}"
> +                  perms       = "${config.perms}"
> +                }
> +              '')
> +              templates);

I think json should be preferred over hcl here.
It's a more nix-native approach and allows the use of attrsets instead of juggling around with multiline strings.
 
Similar how `services.consul.extraConfig` does it (and hopefully `services.vault` after I am done refactoring it).
This would also open up the possibility to properly implement [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) :^)
