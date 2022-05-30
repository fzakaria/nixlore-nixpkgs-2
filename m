From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 01:58:49 +0000
Message-ID: <175349.rc884367212@nixpkgs.nixlore.dev>
In-Reply-To: <175349.patch.19ceefe041d6@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.patch.19ceefe041d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884367212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # though. That is probably the reason why all other plugins use "mkdocs" in
> +  # "pythonImportsCheck" instead of, e.g "mkdocs_exclude".
> +  #
> +  # Having "doCheck" true causes build system to attempt to import
> +  # "mkdocs_exclude" module. This package don't have real tests. Not big deal
> +  # for 50 LOC plugin.
> +  doCheck = false;
> +  pythonImportsCheck = [ "mkdocs" ];

```suggestion
  pythonImportsCheck = [ "mkdocs_exclude" ];
```
That should work.
