From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Thu, 26 Nov 2020 09:38:40 +0000
Message-ID: <95275.rc530894065@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522817362@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522817362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r530894065
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,17 @@ in rec {
>      };
>    };
>  
> +  tmux-fzf = mkDerivation {
> +    pluginName = "tmux-fzf";

This is looking good @KyleOndy, good spot on the `ncurses` dependency.

When it comes to declaring dependencies, you have effectively done so when referring to `pkgs.<package>` in the substitution steps. This can be observed by looking at derivation's inputs.
```sh
# compute derivation path needed for nix show-derivation
nix-instantiate '<nixpkgs>' -A tmuxPlugins.tmux-fzf # see Note 1 on <nixpkgs> 
outputs <path to drv>

nix show-derivation <path to drv>
```
In the output find  `inputDrvs` (the derivation's direct dependencies)
```
"inputDrvs": {                                             
  "/nix/store/10xi5iv5svzxfdxdjzbq0hyxwkyxg8dr-bash-4.4-p23.drv": [          
    "out"                                                  
  ],                                                       
  "/nix/store/7bk8andhhffxcb34nhgrgghillmil8xr-stdenv-linux.drv": [
    "out"                                                  
  ],                 
  "/nix/store/jhnqycphsrkcllwwvb31mgbgdw2br3ij-source.drv": [
    "out"                 
  ],
  "/nix/store/sx2ns26na7yxmm3lwnm6lrnin6b9axi6-ncurses-6.2.drv": [
    "out"
  ],
  "/nix/store/ww9by1sif2l0c1608ry4n86scjrgy6vy-fzf-0.24.3.drv": [
    "out"
  ],
  "/nix/store/yq5r43jzh1nl74xs4x9rcxgvd3xqhnck-gnused-4.8.drv": [
    "out"
  ]
},
```
Note 1
`<nixpkgs>` This is a reference to the location of nixpkgs repository. When in a nix-review pr xxx shell, the `<nixpkgs>` references a locally checked out version of nixpkgs with the PR diff.
