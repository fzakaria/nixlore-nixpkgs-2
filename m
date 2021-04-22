From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Thu, 22 Apr 2021 01:47:52 +0000
Message-ID: <120049.rc618015160@nixpkgs.nixlore.dev>
In-Reply-To: <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r618015160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,68 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper "$out/bin/argocd" "$out/bin/argocd-util" --set ARGOCD_BINARY_NAME argocd-util
> +    makeWrapper "$out/bin/argocd" "$out/bin/argocd-server" --set ARGOCD_BINARY_NAME argocd-server
> +    makeWrapper "$out/bin/argocd" "$out/bin/argocd-repo-server" --set ARGOCD_BINARY_NAME argocd-repo-server
> +    makeWrapper "$out/bin/argocd" "$out/bin/argocd-application-controller" --set ARGOCD_BINARY_NAME argocd-application-controller
> +    makeWrapper "$out/bin/argocd" "$out/bin/argocd-dex" --set ARGOCD_BINARY_NAME argocd-dex

```suggestion
    makeWrapper $out/bin/argocd $out/bin/argocd-util --set ARGOCD_BINARY_NAME argocd-util
    makeWrapper $out/bin/argocd $out/bin/argocd-server --set ARGOCD_BINARY_NAME argocd-server
    makeWrapper $out/bin/argocd $out/bin/argocd-repo-server --set ARGOCD_BINARY_NAME argocd-repo-server
    makeWrapper $out/bin/argocd $out/bin/argocd-application-controller --set ARGOCD_BINARY_NAME argocd-application-controller
    makeWrapper $out/bin/argocd $out/bin/argocd-dex --set ARGOCD_BINARY_NAME argocd-dex
```
