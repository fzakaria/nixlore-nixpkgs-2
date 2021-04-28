From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Wed, 28 Apr 2021 02:18:23 +0000
Message-ID: <120018.rc621758858@nixpkgs.nixlore.dev>
In-Reply-To: <120018.rc620135483@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.rc620135483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r621758858
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -20,12 +22,15 @@ stdenv.mkDerivation {
> [...]
> -    install -D completion/yadm.bash_completion $out/share/bash-completion/completions/yadm.bash
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    installManPage yadm.1
> +    installShellCompletion --zsh --name _yadm completion/zsh/_yadm
> +    installShellCompletion --bash --name yadm.bash completion/bash/yadm

Done.
