From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Tue, 16 Feb 2021 21:50:06 +0000
Message-ID: <106901.rc577161912@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.02b2de8a38bf@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.02b2de8a38bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r577161912
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23196,6 +23196,12 @@ in
>  
>    kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
>  
> +  wrapHelm = callPackage ../applications/networking/cluster/helm/wrapper.nix { };
> +
> +  kubernetes-helm-wrapped = wrapHelm kubernetes-helm-unwrapped {};

```suggestion
  kubernetes-helm-wrapped = wrapHelm kubernetes-helm {};
```
