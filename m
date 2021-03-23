From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: fix nix-shell development environments
Date: Tue, 23 Mar 2021 09:55:56 +0000
Message-ID: <117157.rc599421686@nixpkgs.nixlore.dev>
In-Reply-To: <117157.patch.53737f79cf1e@nixpkgs.nixlore.dev>
References: <117157@nixpkgs.nixlore.dev> <117157.patch.53737f79cf1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117157#discussion_r599421686
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -31,6 +31,17 @@ setuptoolsShellHook() {
> [...]
>          eval "@pythonInterpreter@ -m pip install -e . --prefix $tmp_path \
>            --no-build-isolation >&2"
> +
> +        # setuptools no longer installs a site.py file since version 49. Using
> +        # a sitecustomize.py file is a workaround for making nix-shell
> +        # environments work again.
> +        # See https://github.com/pypa/setuptools/issues/2612
> +        cat >"$tmp_path/@pythonSitePackages@/sitecustomize.py" <<EOF

Our interpreter comes with a `sitecustomize.py`. I suppose this one could take precedence and so it works. This may stop working if we put more logic in the main one though.

I think we could use the existing `sitecustomize.py` for this by just exporting

```
NIX_PYTHONPATH="$tmp_path/@pythonSitePackages@"
```
