From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Mon, 16 Nov 2020 15:37:28 +0000
Message-ID: <95275.rc524359607@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc522817362@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc522817362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r524359607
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

The aim to is create a derivation that captures all dependencies (at the exception of `tmux` perhaps) to use the package. This can be verified in a hermetic environment provided by `nix-shell --pure`.

I recommend to first checkout the PR with [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review). This will checkout the PR in a temporary directory, build the derivation and spawn an interactive shell.
```sh
# run the command at the root of `nixpkgs` repo
nixpkgs-review pr 95275
```

Inside the temporary directory find `shell.nix` and replace its content with the snippet below. This will provide a shell with tmux, the plugin and a tmux config file.
```nix
{ pkgs ? import ./nixpkgs {} }:
with pkgs;
let
  tmuxConfig = ''
    set -g @plugin 'sainnhe/tmux-fzf'

    run '${tmuxPlugins.tmux-fzf}/share/tmux-plugins/tmux-fzf/main.tmux'
  '';
in stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    tmuxPlugins."tmux-fzf"
    tmux
  ];
  unpackPhase = ":";
  installPhase = "touch $out";
  shellHook = ''
    echo "${tmuxConfig}" > $PWD/tmux.config
  '';
}
```

Then run `nix-shell --pure` (by default will use `shell.nix` in the current directory). Once the shell started, run `tmux -f tmux.config` to test the plugin. There we can observe the plugin is not yet functional.

I know of two options to specify dependencies, 1) patch the source files to reference nix store location 2) prefix the entry point's `PATH` with `wrapProgram` ([example](https://github.com/NixOS/nixpkgs/blob/bc714f86a515a558c2f595e1a090e882d08bd7ca/pkgs/os-specific/linux/alsa-utils/default.nix#L19-L21)).
Based on how the plugin is built, `wrapProgram` could be a neat solution.

Now, onto the existing `dependencies` attribute, it appears to do nothing. I would be looking at deprecating its use.

On this output. It shows `fzf` is installed in your profile, but the plugin should work irrespective of whether it is in your profile.
```
> which fzf
/home/kyle/.nix-profile/bin/fzf
```

Let me know if it does not make sense or you have further questions. I am learning too :nerd_face:
