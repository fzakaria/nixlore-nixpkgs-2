From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Fri, 31 Jul 2020 07:38:52 +0000
Message-ID: <94243.rc463453949@nixpkgs.nixlore.dev>
In-Reply-To: <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev> <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#discussion_r463453949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -79,6 +79,16 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>              "docker rmi ${examples.nix.imageName}",
>          )
>  
> +    with subtest(
> +        "Ensure (layered) nix store has correct permissions "
> +        "and that starting un-privileged containers works"

```suggestion
        "and that the container starts when its process does not have uid 0"
```

"Priviliged" refers to containers that run with capabilities that could harm the host.
