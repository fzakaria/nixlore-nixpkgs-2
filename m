From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 00:05:49 +0000
Message-ID: <158486.rc1059690145@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059690145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,252 @@
> [...]
> +      echo "${version}" > VERSION
> +    fi
> +    # Patch shebangs for script run during build
> +    patchShebangs --build "$configureScript"
> +    patchShebangs --build makeit
> +    patchShebangs --build e2e
> +    patchShebangs --build scripts
> +    patchShebangs --build mlocal/scripts

```suggestion
    patchShebangs --build "$configureScript" makeit e2e scripts mlocal/scripts
```
