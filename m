From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] sphinx: 5.3.0 -> 7.0.1
Date: Tue, 25 Jul 2023 15:32:50 +0000
Message-ID: <244625.rc1273735433@nixpkgs.nixlore.dev>
In-Reply-To: <244625.patch.16d6eb60bc29@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev> <244625.patch.16d6eb60bc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625#discussion_r1273735433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-legacy-namespace-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-legacy-namespace-hook.sh
> @@ -0,0 +1,28 @@
> [...]
> +    #
> +    #   https://github.com/pypa/setuptools/discussions/3991
> +    #
> +    SETUPTOOLS_NSPKG_PTH_FILES="$(find "$out/lib" -type f -name '*-nspkg.pth')"
> +    if [[ -n "$SETUPTOOLS_NSPKG_PTH_FILES" ]]; then
> +      find "$out/lib" -type f -name '*-nspkg.pth' -delete
> +    else
> +      echo "No nspkg.pth file is generated anymore. Please remove this hook."

```suggestion
      echo "No nspkg.pth file is generated anymore. Please remove the setuptoolsLegacyNamespaceHook hook."
```
