From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Thu, 06 Jul 2023 20:42:10 +0000
Message-ID: <238378.rc1254898123@nixpkgs.nixlore.dev>
In-Reply-To: <238378.r1517276544@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.r1517276544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1254898123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst/hfst-python.nix b/pkgs/development/libraries/hfst/hfst-python.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hfst
> +  ];
> +  nativeBuildInputs = [
> +    swig
> +  ];
> +  # omorfi-python looks for 'hfst' Python package
> +  postPatch = "sed -i 's/libhfst_swig/hfst/' setup.py";
> +  sourceRoot = "source/python";

```suggestion
python3Packages.buildPythonPackage {
  pname = "hfst-python";
  inherit (hfst) version src;

  sourceRoot = "source/python";

  postPatch = ''
    # omorfi-python looks for 'hfst' Python package
    sed -i 's/libhfst_swig/hfst/' setup.py
  '';

  nativeBuildInputs = [
    swig
  ];

  buildInputs = [
    icu
    hfst
  ];

  setupPyBuildFlags = [
    "--inplace"
  ];
```
