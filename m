From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Thu, 13 Nov 2025 16:54:19 +0000
Message-ID: <209181.rc2524225906@nixpkgs.nixlore.dev>
In-Reply-To: <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2524225906
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,140 @@
> [...]
> +        };
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    assertions = lib.singleton {
> +      assertion = (cfg.settings.fishnet.key == null) != (cfg.keyfile == null);

What about the case where neither are set? Assertions/warnings should also be defined at the top of `config` rather than the bottom.
```suggestion
      assertion = cfg.settings.fishnet.key != null || cfg.keyfile != null;
```
