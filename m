From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 04:05:34 +0000
Message-ID: <153038.rc780732236@nixpkgs.nixlore.dev>
In-Reply-To: <153038.rc780731473@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.rc780731473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780732236
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10178,6 +10178,15 @@ with pkgs;
> [...]
> +  theLoungePlugins = with lib; let
> +    pkgs = filterAttrs (name: _: hasPrefix "thelounge-" name) nodePackages;
> +    getPackagesWithPrefix = prefix: mapAttrs' (name: pkg: nameValuePair (removePrefix ("thelounge-" + prefix + "-") name) pkg) pkgs;
> +  in
> +  {
> +    plugins = getPackagesWithPrefix "plugin";
> +    themes = getPackagesWithPrefix "theme";
> +  };

Fixed.
```
nix-repl> builtins.attrNames theLoungePlugins.plugins
[ "closepms" "giphy" "shortcuts" ]

nix-repl> builtins.attrNames theLoungePlugins.themes
[ "abyss" "amoled" "amoled-sourcecodepro" "bdefault" "bmorning" "chord" "classic" "common" "crypto" "discordapp" "dracula" "dracula-official" "flat-blue" "flat-dark" "gruvbox" "hexified" "ion" "light" "midnight" "mininapse" "monokai-console" "mortified" "neuron-fork" "new-morning" "new-morning-compact" "nologo" "nord" "onedark" "purplenight" "scoutlink" "seraphimrp" "solarized" "solarized-fork-monospace" "zenburn" "zenburn-monospace" "zenburn-sourcecodepro" ]
```
