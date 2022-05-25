From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix passthru.kernelspec regression
Date: Wed, 25 May 2022 21:40:32 +0000
Message-ID: <174139.rc882137784@nixpkgs.nixlore.dev>
In-Reply-To: <174139.patch.8711501e9612@nixpkgs.nixlore.dev>
References: <174139@nixpkgs.nixlore.dev> <174139.patch.8711501e9612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174139#discussion_r882137784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -172,6 +172,7 @@ let
>  in
>  # A wrapper around sage that makes sure sage finds its docs (if they were build).
>  callPackage ./sage.nix {
> -  inherit sage-tests sage-with-env sagedoc jupyter-kernel-specs;
> +  inherit sage-tests sage-with-env sagedoc;
> +  inherit jupyter-kernel-definition jupyter-kernel-specs;

```suggestion
  inherit sage-tests sage-with-env sagedoc jupyter-kernel-definition jupyter-kernel-specs;
```
