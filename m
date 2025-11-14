From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Fri, 14 Nov 2025 02:36:51 +0000
Message-ID: <209181.rc2525565311@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2524225906@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2524225906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2525565311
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

You're absolutely right, sorry! Somehow I forgot for a second that assertions work the opposite from warnings (`true != true` -> `false`, which is correct here but wouldn't be in a warning), then remembered that when I was making the suggestion, but also forgot both options can't be set at the same time.

Sorry again, thanks for calling me out. Think I need more sleep...
