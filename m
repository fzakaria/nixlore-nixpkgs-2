From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Thu, 22 Apr 2021 01:48:10 +0000
Message-ID: <120049.rc618015667@nixpkgs.nixlore.dev>
In-Reply-To: <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r618015667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,68 @@
> [...]
> +    $out/bin/argocd version --client | grep ${tag} > /dev/null
> +    $out/bin/argocd-util version | grep ${tag} > /dev/null
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -Dm755 "$GOPATH/bin/cmd" -T "$out/bin/argocd"

```suggestion
    install -Dm755d "$GOPATH/bin/cmd" -T $out/bin/argocd
```
