From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 12:54:37 +0000
Message-ID: <163964.rc867980207@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.84ed70a789f8@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.84ed70a789f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r867980207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  format = "pyproject"; # when fetchFromGitHub
> +
> +  src = fetchFromGitHub {
> +    owner = "strictdoc-project";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-PtzRJUvv+Oee08+sdakFviKIhwfLngyal1WSWDtMELg=";
> +  };

```suggestion
  };

  postPatch = ''
    substituteInPlace ./tests/unit/conftest.py --replace \
       "os.path.abspath(os.path.join(__file__, \"../../../../reqif\"))" \
      "\"${placeholder "out"}/${python3.sitePackages}/reqif\""
    substituteInPlace pyproject.toml --replace "^" ">="
    substituteInPlace requirements.txt --replace "==" ">="
  '';
```
