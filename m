From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskwarrior: cleanup postInstall
Date: Sun, 05 Mar 2023 16:40:43 +0000
Message-ID: <219544.rc1125697783@nixpkgs.nixlore.dev>
In-Reply-To: <219544.rc1125564103@nixpkgs.nixlore.dev>
References: <219544@nixpkgs.nixlore.dev> <219544.rc1125564103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219544#discussion_r1125697783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
> @@ -26,10 +26,11 @@ stdenv.mkDerivation rec {
> [...]
> -    ln -s "../../doc/task/scripts/bash/task.sh" "$out/share/bash-completion/completions/task.bash"
> -    mkdir -p "$out/share/fish/vendor_completions.d"
> -    ln -s "../../../share/doc/task/scripts/fish/task.fish" "$out/share/fish/vendor_completions.d/"
> +    installShellCompletion --bash $out/share/doc/task/scripts/bash/task.sh
> +    rm -r $out/share/doc/task/scripts/bash
> +    installShellCompletion --fish $out/share/doc/task/scripts/fish/task.fish
> +    rm -r $out/share/doc/task/scripts/fish
> +    mv $out/share/doc/task/scripts/vim $out/share/vim-plugins

> I don't think moving it to `$out/share/vim-plugins` accomplishes anything since we already have a vim plugin

Personally,I don't use `vimPlugins` at all, and I define all vim plugins imperatively. I want to believe there are more users like me out there. Hence I think all packages that provide vim plugins like this, should put these vim files in a more predictable path.

We can argue about the path though, your comment made me take a packages survey with `nix-locate`. And:

- `share/vim-plugins`: 5 packages:
- - `txr`
- - `tamarin-prover`
- - `rosie`
- - `fzf`
- - `boogie`
- `share/vim/`: 9 packages:
- - `quick-lint-js`
- - `python39Packages.powerline`
- - `poke`
- - `libvarlink`
- - `firejail`
- - `arcanPackages.espeak`
- - `cmake`
- - `clisp`
- - `augeas`

Only `taskwarrior` installs these files to `share/doc/${pname}/scripts/vim`.

Considering also the `runtimepath`s of `vim` and `neovim`, I think it reached the conclusion that like `rosie`, I should also `ln -s $out/share/vim-plugins/task $out/share/nvim/site/task` which is pushed now.
