From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Wed, 17 Mar 2021 08:14:27 +0000
Message-ID: <116325.rc595794147@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593938939@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593938939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r595794147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.9.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mpvj8imsaqhrgfq1cxx16flc5201y78kqa7bh2i5zxsc29843mx";
> +  };
> +
> +  pythonImportsCheck = [ "packageurl" ];

I get
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.9.2, pytest-6.1.2, py-1.9.0, pluggy-0.13.1
rootdir: /build/packageurl-python-0.9.4, configfile: setup.cfg
collected 258 items

tests/test_packageurl.py .....................................           [ 14%]
tests/contrib/test_get_path_segments.py ...                              [ 15%]
tests/contrib/test_purl2url.py ..                                        [ 16%]
tests/contrib/test_url2purl.py ......................................... [ 32%]
........................................................................ [ 60%]
........................................................................ [ 87%]
...............................                                          [100%]

============================= 258 passed in 0.84s ==============================
Finished executing pytestCheckPhase
```
So everything seems to work.
