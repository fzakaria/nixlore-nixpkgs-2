From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 11 Mar 2022 14:23:29 +0000
Message-ID: <163522.rc824757309@nixpkgs.nixlore.dev>
In-Reply-To: <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r824757309
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -28,13 +28,15 @@ buildGoModule rec {
> [...]
>        "-X ${package_url}.gitTreeState=clean"
>      ];
>  
>    # Test is disabled because ksonnet is missing from nixpkgs.
>    # Log: https://gist.github.com/superherointj/79cbdc869dfd44d28a10dc6746ecb3f9
> +  # TODO Remove it in next release
> +  # https://github.com/argoproj/argo-cd/commit/df2d6497513630f873dc17452f5ad05aac4188d0
>    doCheck = false;

```suggestion
```
As tests are working now, remove: (1) comments (2) `doCheck` notation (3) ksonnet. By default, it will work.
