From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:43:18 +0000
Message-ID: <216230.rc1105541889@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105541889
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,143 @@
> [...]
> +            });
> +          };
> +        };
> +      });
> +    };
> +  };
> +  config = mkIf (cfg.instances != {}) {
> +    systemd.services = listToAttrs (mapAttrsFlatten (name: value: nameValuePair "vault-agent-${name}" (createAgentInstance value name)) cfg.instances);

`mapAttrsFlatten` is deprecated, and in this case can be replaced with `mapAttrs'`:
```suggestion
    systemd.services = mapAttrs'
      (name: value: nameValuePair "vault-agent-${name}" (createAgentInstance value name))
      cfg.instances;
```
