From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{sseclient-py,python-nest}: init
Date: Sat, 03 Oct 2020 14:52:35 +0000
Message-ID: <98641.rc499154410@nixpkgs.nixlore.dev>
In-Reply-To: <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
References: <98641@nixpkgs.nixlore.dev> <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98641#discussion_r499154410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nest/default.nix b/pkgs/development/python-modules/python-nest/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12iyypbl92ybh8w1bf4z0c2g0sb9id2c07c89vzvnlxgjylw3wbi";
> +  };
> +
> +  propagatedBuildInputs = [ python-dateutil requests six sseclient-py ];
> +  pythonImportsCheck = [ "nest" ];

```suggestion
  # has no tests
  doCheck = false;
  pythonImportsCheck = [ "nest" ];
```
