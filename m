From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Fri, 26 Sep 2025 17:03:05 +0000
Message-ID: <207108.rc2382962244@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r2382962244
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  cfg = config.nix.monitored;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.ners ];
> +
> +  options.nix.monitored = with lib; {
> +    enable = mkEnableOption (mdDoc "nix-monitored, an improved output formatter for Nix");

```suggestion
    enable = mkEnableOption "nix-monitored, an improved output formatter for Nix";
```

etc. mdDoc should be removed.
