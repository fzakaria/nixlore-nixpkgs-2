From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 18 Mar 2022 21:55:55 +0000
Message-ID: <163522.rc830372831@nixpkgs.nixlore.dev>
In-Reply-To: <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r830372831
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -55,6 +41,12 @@ buildGoModule rec {
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/argocd version --client | grep ${tag} > /dev/null
> +    $out/bin/argocd-util version --client | grep ${tag} > /dev/null
> +  '';
> +
>    postInstall = ''
>      for appname in argocd-util argocd-server argocd-repo-server argocd-application-controller argocd-dex ; do

```suggestion
```

Because package is restricted to 'cmd'.  Remove:
```
for appname in argocd-util argocd-server argocd-repo-server argocd-application-controller argocd-dex ; do
   makeWrapper $out/bin/argocd $out/bin/$appname --set ARGOCD_BINARY_NAME $appname
done
```
