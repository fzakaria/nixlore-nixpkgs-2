From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.find-libpython: init at 0.3.0
Date: Thu, 11 May 2023 17:02:46 +0000
Message-ID: <231183.rc1191466746@nixpkgs.nixlore.dev>
In-Reply-To: <231183.rc1190612004@nixpkgs.nixlore.dev>
References: <231183@nixpkgs.nixlore.dev> <231183.rc1190612004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231183#discussion_r1191466746
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/find-libpython/default.nix b/pkgs/development/python-modules/find-libpython/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.3.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-bn/l2a9/rW3AZstVFaDpyQpx8f6yuy+OTNu0+DJ26eU=";
> +  };
> +

With `pythonImportsCheck`,

```
pytestCheckPhase                                                                                                                                                                               
Executing pytestCheckPhase                                                                                                                                                                     
============================= test session starts ==============================                                                                                                               
platform linux -- Python 3.8.16, pytest-7.2.1, pluggy-1.0.0                                                                                                                                    
rootdir: /build/find_libpython-0.3.0                                                                                                                                                           
collected 1 item                                                                                                                                                                               
                                                                                                                                                                                               
tests/test_find_libpython.py .                                           [100%]                                                                                                                
                                                                                                                                                                                               
============================== 1 passed in 0.03s ===============================                                                                                                               
Finished executing pytestCheckPhase
```
