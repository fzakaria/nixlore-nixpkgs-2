From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: Add terminfo output
Date: Sat, 05 Jun 2021 14:49:49 +0000
Message-ID: <125320.rc645999537@nixpkgs.nixlore.dev>
In-Reply-To: <125320.patch.814fe0bdd6fe@nixpkgs.nixlore.dev>
References: <125320@nixpkgs.nixlore.dev> <125320.patch.814fe0bdd6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125320#discussion_r645999537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -78,10 +81,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
>    buildInputs = runtimeDeps;
>  
> +  postInstall = ''
> +    mkdir -p $terminfo/share/terminfo/w
> +    tic -x -o $terminfo/share/terminfo termwiz/data/wezterm.terminfo
> +    mkdir -p $out/nix-support

```suggestion
    mkdir -p $terminfo/share/terminfo/w $out/nix-support
    tic -x -o $terminfo/share/terminfo termwiz/data/wezterm.terminfo
```
