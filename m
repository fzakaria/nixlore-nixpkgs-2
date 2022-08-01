From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-tools: fix build
Date: Mon, 01 Aug 2022 11:03:37 +0000
Message-ID: <184326.rc934405308@nixpkgs.nixlore.dev>
In-Reply-To: <184326.rc934371983@nixpkgs.nixlore.dev>
References: <184326@nixpkgs.nixlore.dev> <184326.rc934371983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184326#discussion_r934405308
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -25,11 +26,14 @@ buildPythonPackage rec {
>      hash = "sha256-Oeiu5GVEbgInjYDb69QyXR3YYzJI9DITxzol9Y59ilU=";
>    };
>  
> +  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];

I didn't open an upstream issue because I can't reproduce this behaviour outside of the build environment, if I run this locally:
```python
from build import BuildException
from build.util import project_wheel_metadata
import os

try:
    metadata = project_wheel_metadata(
        os.path.dirname(os.path.abspath("setup.py"))
    )
except StopIteration as e:
    print(f"exception: {e}")
```
I get:
`build.BuildException: Source /tmp/tmp.T1x1RXQnK6 does not appear to be a Python project: no pyproject.toml or setup.py`

I guess the `StopIteration` exception must be specific to pytest or the build env.
