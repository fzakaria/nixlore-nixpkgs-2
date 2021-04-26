From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Mon, 26 Apr 2021 09:40:36 +0000
Message-ID: <120018.rc620135483@nixpkgs.nixlore.dev>
In-Reply-To: <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r620135483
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
    installShellCompletion --cmd yadm \
      --zsh completion/zsh/_yadm \
      --bash completion/bash/yadm
```
