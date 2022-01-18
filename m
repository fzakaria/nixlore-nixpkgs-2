From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add cachix-agent service
Date: Tue, 18 Jan 2022 15:11:10 +0000
Message-ID: <155009.rc786855295@nixpkgs.nixlore.dev>
In-Reply-To: <155009.patch.91cc0cf63bc9@nixpkgs.nixlore.dev>
References: <155009@nixpkgs.nixlore.dev> <155009.patch.91cc0cf63bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155009#discussion_r786855295
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.cachix-agent = {
> +      description = "Cachix Deploy Agent";
> +      after = ["network.target"];

we've seen recently that `network.target` is not strong enough to avoid spurious failures during boot if DNS takes a while to appear. maybe?
```suggestion
      after = ["network-online.target"];
```
