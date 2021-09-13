From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cliff: fix missing dependency, tests and adopt to openstack team
Date: Mon, 13 Sep 2021 14:39:41 +0000
Message-ID: <137557.rc707401208@nixpkgs.nixlore.dev>
In-Reply-To: <137557.patch.1efdeb8767c6@nixpkgs.nixlore.dev>
References: <137557@nixpkgs.nixlore.dev> <137557.patch.1efdeb8767c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137557#discussion_r707401208
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopage/default.nix b/pkgs/development/python-modules/autopage/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "18f511d8ef2e4d3cc22a986d345eab0e03f95b9fa80b74ca63b7fb001551dc42";
> +  };
> +

`autopage` tests only run after adding:
```
  checkInputs = [
    fixtures
    pytestCheckHook
  ];
```
