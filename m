From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: switch to github version to enable tests
Date: Wed, 22 Sep 2021 22:29:29 +0000
Message-ID: <139021.rc714354767@nixpkgs.nixlore.dev>
In-Reply-To: <139021.rc714349988@nixpkgs.nixlore.dev>
References: <139021@nixpkgs.nixlore.dev> <139021.rc714349988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139021#discussion_r714354767
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -1,26 +1,36 @@
> [...]
> +    stestr run
> +  '';
>  
>    postInstall = ''
> -      installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
> -      installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh
> +    installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
> +    installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh

pretty sure it is intended, usually the zsh completion files have a `_` in the front


also see [nixpkgs doc](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/setup-hooks/install-shell-files.sh#L88)
> `installShellCompletion --zsh --name _foobar share/completions.zsh`
