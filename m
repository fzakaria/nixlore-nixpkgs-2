From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skim: refactor and init module
Date: Sat, 03 Dec 2022 21:37:39 +0000
Message-ID: <204352.rc1038874833@nixpkgs.nixlore.dev>
In-Reply-To: <204352.patch.a78621f9b02c@nixpkgs.nixlore.dev>
References: <204352@nixpkgs.nixlore.dev> <204352.patch.a78621f9b02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204352#discussion_r1038874833
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/skim.nix b/nixos/modules/programs/skim.nix
> @@ -0,0 +1,26 @@
> [...]
> +    programs.skim = {
> +      fuzzyCompletion = mkEnableOption (mdDoc "fuzzy Completion with skim");
> +      keybindings = mkEnableOption (mdDoc "skim keybindings");
> +    };
> +  };
> +  config = {
> +    environment.systemPackages = optional (cfg.keybindings || cfg.fuzzyCompletion) pkgs.skim;
> +    programs.bash.interactiveShellInit = optionalString cfg.fuzzyCompletion ''

```suggestion

    programs.bash.interactiveShellInit = optionalString cfg.fuzzyCompletion ''
```
