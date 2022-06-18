From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:36:09 +0000
Message-ID: <158486.rc901013531@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901013531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +    # shellcheck disable=SC2086
> +    $configureScript -V ${version} "''${flagsArray[@]}"
> +    unset flagsArray
> +
> +    # End of the code from pkgs/stdenv/generic/setup.sh configurPhase
> +
> +    # Don't install SUID binaries
> +    sed -i 's/-m 4755/-m 755/g' builddir/Makefile

```suggestion
```
Nix removes the suid bit. We don't need to do that.
