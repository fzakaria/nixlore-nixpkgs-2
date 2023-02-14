From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:37:18 +0000
Message-ID: <216230.rc1105534491@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105534491
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +let
> +  cfg = config.services.vault-agent;
> +  opt = options.services.vault-agent;
> +  createAgentInstance = cfg: name:
> +    let
> +      configFile = pkgs.writeText "${name}.hcl" ''
> +          pid_file = "/run/${name}.pid"

this could easily collide with other services.
```suggestion
          pid_file = "/run/vault-agent/${name}.pid"
```
