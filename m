From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamlink: 3.2.0 -> 5.0.1; pythonPackages.versioningit: init at 2.0.1
Date: Tue, 04 Oct 2022 13:05:51 +0000
Message-ID: <180910.rc986841103@nixpkgs.nixlore.dev>
In-Reply-To: <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev> <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910#discussion_r986841103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "2.0.1";
> +  disabled = pythonOlder "3.8";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-gJfiYNm99nZYW9gTO/e1//rDeox2KWJVtC2Gy1EqsuM=";
> +  };

```suggestion
  };

  postPatch = ''
    substituteInPlace tox.ini \
      --replace "--cov=versioningit" "" \
      --replace "--cov-config=tox.ini" "" \
      --replace "--no-cov-on-fail" ""
  '';
```
