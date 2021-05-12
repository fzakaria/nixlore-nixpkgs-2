From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-dmidecode: init at 0.1.0
Date: Wed, 12 May 2021 07:19:22 +0000
Message-ID: <122555.rc630786162@nixpkgs.nixlore.dev>
In-Reply-To: <122555.patch.e8ab2b3eebf5@nixpkgs.nixlore.dev>
References: <122555@nixpkgs.nixlore.dev> <122555.patch.e8ab2b3eebf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122555#discussion_r630786162
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-dmidecode/default.nix b/pkgs/development/python-modules/py-dmidecode/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1bv1vmhj8h520kj6slwpz16xfmgp117yjjkfyihkl5ix6mn5zkpa";
> +  };
> +
> +  propagatedBuildInputs = [ dmidecode ];
> +

The project has no tests (-> `Ran 0 tests in 0.000s`). 

```suggestion
  propagatedBuildInputs = [ dmidecode ];

  # Project has no tests
  doCheck = false;
  pythonImportsCheck = [ "dmidecode" ];

```
