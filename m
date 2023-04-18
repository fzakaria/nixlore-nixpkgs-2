From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 18 Apr 2023 15:52:51 +0000
Message-ID: <216230.rc1170247190@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1167969298@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1167969298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1170247190
X-GitHub-Login: tcheronneau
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

You're totally right ! It would be way better. 
I begun to work on it but again I'm not yet good enough with Nix language part so I don't really see how I could implement the mkTemplates part using Nix syntax. 
Do you have any example that could help me solve that part ?
