From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: build from source and enable python bindings
Date: Wed, 21 Apr 2021 00:40:52 +0000
Message-ID: <119997.rc617124944@nixpkgs.nixlore.dev>
In-Reply-To: <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
References: <119997@nixpkgs.nixlore.dev> <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119997#discussion_r617124944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -1,8 +1,62 @@
> [...]
> +  # something called CPack to create the tarball, but it's not obvious to me
> +  # *how* that happens, or how to intercept it to just get the structured
> +  # library output.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out $py/nix-support
> +    echo "${python3}" >> $py/nix-support/propagated-build-inputs

```suggestion
    echo "${python}" >> $py/nix-support/propagated-build-inputs
```
