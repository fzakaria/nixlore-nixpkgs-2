From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: add release note for 3.x
Date: Mon, 26 Apr 2021 00:15:43 +0000
Message-ID: <120569.rc619904439@nixpkgs.nixlore.dev>
In-Reply-To: <120569@nixpkgs.nixlore.dev>
References: <120569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120569#discussion_r619904439
X-GitHub-Login: SuperSandro2000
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

```suggestion
    installShellCompletion --cmd ydm \
      --zsh completion/zsh/_yadm \
      --bash completion/bash/yadm
```
