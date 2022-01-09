From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 03:52:12 +0000
Message-ID: <153038.rc780731473@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780731473
X-GitHub-Login: mweinelt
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

```
$ nix-build -A theLoungePlugins.plugins.
closepms                                  thelounge-theme-common                    thelounge-theme-light                     thelounge-theme-onedark                 
giphy                                     thelounge-theme-crypto                    thelounge-theme-midnight                  thelounge-theme-purplenight             
shortcuts                                 thelounge-theme-discordapp                thelounge-theme-mininapse                 thelounge-theme-scoutlink               
thelounge-theme-abyss                     thelounge-theme-dracula                   thelounge-theme-monokai-console           thelounge-theme-seraphimrp              
thelounge-theme-amoled                    thelounge-theme-dracula-official          thelounge-theme-mortified                 thelounge-theme-solarized               
thelounge-theme-amoled-sourcecodepro      thelounge-theme-flat-blue                 thelounge-theme-neuron-fork               thelounge-theme-solarized-fork-monospace
thelounge-theme-bdefault                  thelounge-theme-flat-dark                 thelounge-theme-new-morning               thelounge-theme-zenburn                 
thelounge-theme-bmorning                  thelounge-theme-gruvbox                   thelounge-theme-new-morning-compact       thelounge-theme-zenburn-monospace       
thelounge-theme-chord                     thelounge-theme-hexified                  thelounge-theme-nologo                    thelounge-theme-zenburn-sourcecodepro   
thelounge-theme-classic                   thelounge-theme-ion                       thelounge-theme-nord                                              

$ nix-build -A theLoungePlugins.themes.
abyss                       common                      gruvbox                     mortified                   purplenight                 thelounge-plugin-shortcuts
amoled                      crypto                      hexified                    neuron-fork                 scoutlink                   zenburn                   
amoled-sourcecodepro        discordapp                  ion                         new-morning                 seraphimrp                  zenburn-monospace         
bdefault                    dracula                     light                       new-morning-compact         solarized                   zenburn-sourcecodepro     
bmorning                    dracula-official            midnight                    nologo                      solarized-fork-monospace                              
chord                       flat-blue                   mininapse                   nord                        thelounge-plugin-closepms                             
classic                     flat-dark                   monokai-console             onedark                     thelounge-plugin-giphy
```

Looks like you found more themes (and plugins?) than you bargained for?
