From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyctr: init at 0.6.0
Date: Mon, 28 Feb 2022 18:48:01 +0000
Message-ID: <161602.rc816160349@nixpkgs.nixlore.dev>
In-Reply-To: <161602.patch.b227d1339bf8@nixpkgs.nixlore.dev>
References: <161602@nixpkgs.nixlore.dev> <161602.patch.b227d1339bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161602#discussion_r816160349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyctr/default.nix b/pkgs/development/python-modules/pyctr/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-05lMcsIeJIHI3LwHQTjr4M+bn1FG+GQscuGq34XxjK8=";
> +  };
> +
> +  propagatedBuildInputs = [ pycryptodomex ];
> +
> +  pythonImportsCheck = [ "pyctr" ];
> +
> +  disabled = pythonOlder "3.7";

to be more aligned with other expressions. `disabled` should follow version
```suggestion
  version = "0.6.0";
  disabled = pythonOlder "3.7";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-05lMcsIeJIHI3LwHQTjr4M+bn1FG+GQscuGq34XxjK8=";
  };

  propagatedBuildInputs = [ pycryptodomex ];

  pythonImportsCheck = [ "pyctr" ];
```
