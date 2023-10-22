From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:19:45 +0000
Message-ID: <255540.rc1367971342@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367971342
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
> @@ -0,0 +1,83 @@
> [...]
> +      };
> +
> +      stateDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/keylime/";
> +        defaultText = literalExpression "/var/lib/keylime/";
> +        description = lib.mdDoc "State directory for keylime";
> +      };

Is there any reason why people would like to keep this elsewhere than `/var/lib/keylime`? Elsewise, we could maybe just use systemd's `StateDirectory`
