From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Tue, 24 Nov 2020 05:11:51 +0000
Message-ID: <95275.rc529207038@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522817362@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522817362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r529207038
X-GitHub-Login: KyleOndy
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

I was able to get the plugin working using the following as my `shell.nix`. Notably I dropped the ` set -g @plugin 'sainnhe/tmux-fzf'` line as the `run` command takes care of loading the plugin. The plugin also requires `ncurses`.

I was able to get the plugin working using the following as my `shell.nix`. I am still unclear on how to declare the `fzf` and `ncurses` dependencies.

```nix
{ pkgs ? import ./nixpkgs {} }:
with pkgs;
let
  tmuxConfig = ''
    run '${tmuxPlugins.tmux-fzf}/share/tmux-plugins/tmux-fzf/main.tmux'
  '';
in stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    tmuxPlugins."tmux-fzf"
    tmux
    ncurses
  ];
  unpackPhase = ":";
  installPhase = "touch $out";
  shellHook = ''
    echo "${tmuxConfig}" > $PWD/tmux.config
  '';
}
```
