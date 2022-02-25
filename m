From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyctr: init at 0.6.0
Date: Fri, 25 Feb 2022 11:12:49 +0000
Message-ID: <161602.rc814683755@nixpkgs.nixlore.dev>
In-Reply-To: <161602.patch.b227d1339bf8@nixpkgs.nixlore.dev>
References: <161602@nixpkgs.nixlore.dev> <161602.patch.b227d1339bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161602#discussion_r814683755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyctr/default.nix b/pkgs/development/python-modules/pyctr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-05lMcsIeJIHI3LwHQTjr4M+bn1FG+GQscuGq34XxjK8=";
> +  };
> +
> +  propagatedBuildInputs = [ pycryptodomex ];
> +
> +  doCheck = pythonAtLeast "3.6";

```suggestion
    disabled = pythonOlder "3.7";
```

see https://github.com/ihaveamac/pyctr/blob/master/setup.py#L12
