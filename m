From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Mon, 07 Mar 2022 16:40:04 +0000
Message-ID: <149729.rc820890217@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc820605501@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc820605501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r820890217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-/eTRyxFyAKQMzE/JjdoEN3w0lRiaIJcsJHTWV8M0CYQ=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov

You want the following:

```nix
postPatch = ''
  substituteInPlace setup.cg \
    --replace "--cov=kiss_headers --doctest-modules --cov-report=term-missing -rxXs" "--doctest-modules -rxXs"
'';
```
