From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Mon, 25 Jul 2022 14:06:27 +0000
Message-ID: <182206.rc928926803@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r928926803
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    warnings = (if cfg.hostSettings ? Password then [''
> +      You have defined a host password using the hostSettings option, which
> +      will be ignored. Use the dedicated passwordFile option instead.
> +    ''] else
> +      [ ]);

```suggestion
    warnings = optional (cfg.hostSettings ? Password) ''
      You have defined a host password using the hostSettings option, which
      will be ignored. Use the dedicated passwordFile option instead.
    '';
```
