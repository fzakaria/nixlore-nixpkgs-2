From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Mon, 05 Sep 2022 09:03:10 +0000
Message-ID: <188970.rc962670721@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958841021@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r962670721
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cd python
> +    export OPENMM_INCLUDE_PATH=$out/include
> +    export OPENMM_LIB_PATH=$out/lib
> +    python setup.py build && python setup.py install --prefix=$out
> +  '';
> +
> +  # Needs to explicitly set PYTHONPATH when using.
> +  #pythonImportsCheck = [ "openmm.app" ];

> Is there any confusion on the module name due to the presence of a folder in the working directory of something?

No I don't think so. Happens even from an empty directory and the directory structure of the result looks perfectly normal:

```
result/lib/
├── libOpenMMAmoeba.so
├── libOpenMMDrude.so
├── libOpenMMRPMD.so
├── libOpenMM.so -> libOpenMM.so.7.7
├── libOpenMM.so.7.7
├── plugins
│   ├── libOpenMMAmoebaOpenCL.so
│   ├── libOpenMMAmoebaReference.so
│   ├── libOpenMMCPU.so
│   ├── libOpenMMDrudeOpenCL.so
│   ├── libOpenMMDrudeReference.so
│   ├── libOpenMMOpenCL.so
│   ├── libOpenMMPME.so
│   ├── libOpenMMRPMDOpenCL.so
│   └── libOpenMMRPMDReference.so
└── python3.10
    └── site-packages
        ├── openmm
        ├── OpenMM-7.7.0-py3.10.egg-info
        └── simtk
``` 



> If the python package can't be imported it is likely broken and does not work correct.

Works perfectly as expected when one sets the PYTHONPATH. That is not the problem.
