From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.construct: Remove pytest-benchmark check dependency
Date: Fri, 26 Nov 2021 20:25:43 +0000
Message-ID: <126173.rc757685365@nixpkgs.nixlore.dev>
In-Reply-To: <126173.patch.42f45d6fb5dd@nixpkgs.nixlore.dev>
References: <126173@nixpkgs.nixlore.dev> <126173.patch.42f45d6fb5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126173#discussion_r757685365
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/construct/2.10.54.nix b/pkgs/development/python-modules/construct/2.10.54.nix
> @@ -14,7 +14,7 @@ buildPythonPackage rec {
>      sha256 = "1mqspsn6bf3ibvih1zna2glkg8iw7vy5zg9gzg0d1m8zcndk2c48";
>    };
>  
> -  checkInputs = [ pytestCheckHook pytest-benchmark enum34 numpy ];
> +  checkInputs = [ pytestCheckHook enum34 numpy ];

`enum34` can be removed as well. The module only supports [Python > 3.6](https://github.com/construct/construct/blob/master/setup.py#L19).

Could you please add `disabled = pythonOlder "3.6";` to make sure that we respect upstream's limit of the Python release?
