From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskwarrior: cleanup postInstall
Date: Sat, 04 Mar 2023 21:48:06 +0000
Message-ID: <219544.rc1125564103@nixpkgs.nixlore.dev>
In-Reply-To: <219544.patch.6a716cabeb3a@nixpkgs.nixlore.dev>
References: <219544@nixpkgs.nixlore.dev> <219544.patch.6a716cabeb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219544#discussion_r1125564103
X-GitHub-Login: oxalica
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

So it comes with a vim plugin. Would be great to also wrap it under `vimPlugins`. `fzf` can be a reference:
https://github.com/NixOS/nixpkgs/blob/fbe74fa34622137b15904f6a3e3520f4f2daba6d/pkgs/applications/editors/vim/plugins/overrides.nix#L467-L476
