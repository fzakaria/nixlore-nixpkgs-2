From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Wed, 30 Nov 2022 17:06:38 +0000
Message-ID: <187032.rc1036233429@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r1036233429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-requirements-txt/default.nix b/pkgs/development/python-modules/hatch-requirements-txt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  format = "pyproject";
> +  disabled = pythonOlder "3.6.1";
> +
> +  # We use the Pypi release, as it provides prebuild webui assets,
> +  # and its releases are also more frequent than github tags
> +  src = fetchPypi {
> +    inherit version;
> +    pname = builtins.replaceStrings ["-"] ["_"] pname;

```suggestion
    pname = lib.replaceStrings ["-"] ["_"] pname;
```
