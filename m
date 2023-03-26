From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Sun, 26 Mar 2023 19:16:52 +0000
Message-ID: <221220.rc1148625737@nixpkgs.nixlore.dev>
In-Reply-To: <221220.patch.9a8b829a8944@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.patch.9a8b829a8944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1148625737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-g96eeaqN9taPED4u+UKUcoitf5aTGFrW2/TOHoHEVHs=";
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook psutil cbor2 pytest-benchmark ];
> +  pythonImportsCheck = [ "pycddl" ];
> +  pytestFlagsArray = [ "--benchmark-disable" ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook psutil cbor2 ];
  pythonImportsCheck = [ "pycddl" ];
```
Please patch benchmark out it instead to avoid the extra dependencies
