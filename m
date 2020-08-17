From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 06:35:32 +0000
Message-ID: <94442.rc471258555@nixpkgs.nixlore.dev>
In-Reply-To: <94442.patch.dca51dc3fd6c@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.patch.dca51dc3fd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r471258555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -153,7 +153,10 @@ in
>  
>    buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
>  
> -  buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
> +  # TODO: eventually migrate everything to buildFHSUserEnvBubblewrap
> +  buildFHSUserEnv = buildFHSUserEnvChrootenv;
> +  buildFHSUserEnvChrootenv = callPackage ../build-support/build-fhs-userenv { };
> +  buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv-bw { };

```suggestion
  buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv/bubblewrap.nix { };
```
