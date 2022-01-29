From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 16:47:14 +0000
Message-ID: <157046.rc795073631@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r795073631
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,472 @@
> [...]
> +
> +    users.users.headscale = mkIf (cfg.user == "headscale") {
> +      description = "headscale user";
> +      home = dataDir;
> +      group = cfg.group;
> +      isSystemUser = true;
> +    };
> +  };

```suggestion
```
did this survive the `optionalAttrs -> mkIf` change? in any case the systemd service below should be in the mkIf, not outside of it.
