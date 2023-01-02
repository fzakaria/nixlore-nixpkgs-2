From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Mon, 02 Jan 2023 20:57:19 +0000
Message-ID: <208380.rc1060187069@nixpkgs.nixlore.dev>
In-Reply-To: <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1060187069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,58 @@
> [...]
> +    cd $packageBaseDir
> +    cp -a $extractedZip/* .
> +    ${patchesInstructions.${package.name}}
> +  '') packages);
> +
> +  # We never attempt to strip. This is not required since we're doing binary
> +  # deployments. Moreover, some executables that have been patched with patchelf
> +  # may not work any longer after they have been stripped.

```suggestion
  # Some executables that have been patched with patchelf may not work any longer after they have been stripped.
```
We keep strip on anyway. Sometimes upstream forgets to strip and stripping a stripped binary is a noop and costs no time.
