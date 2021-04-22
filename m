From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Thu, 22 Apr 2021 01:48:24 +0000
Message-ID: <120049.rc618016100@nixpkgs.nixlore.dev>
In-Reply-To: <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r618016100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,68 @@
> [...]
>    preBuild = ''
>      packr
>    '';
>  
> +  buildFlagsArray =
> +    let package_url = "github.com/argoproj/argo-cd/v2/common"; in
> +    [
> +      "-ldflags="

```suggestion
      "-ldflags="
      "-s -w"
```
