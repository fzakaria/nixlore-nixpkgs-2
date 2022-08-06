From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.camply: init at 0.22.1
Date: Sat, 06 Aug 2022 00:56:49 +0000
Message-ID: <184315.c1207111749@nixpkgs.nixlore.dev>
In-Reply-To: <184315@nixpkgs.nixlore.dev>
References: <184315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184315#issuecomment-1207111749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the following error:
```shell
[nix-shell:~/.cache/nixpkgs-review/pr-184315]$ camply
Traceback (most recent call last):
  File "/nix/store/sc8ywsj5awqgjf9ki0g94f7ipg0r52zb-python3.10-camply-0.4.8/bin/.camply-wrapped", line 6, in <module>
    from camply.cli import cli
  File "/nix/store/ppvd9bxs4cb52pm17qfszlwxkbz1221f-python3.9-camply-0.4.8/lib/python3.9/site-packages/camply/__init__.py", line 8, in <module>
    from .providers import RecreationDotGov, YellowstoneLodging
  File "/nix/store/ppvd9bxs4cb52pm17qfszlwxkbz1221f-python3.9-camply-0.4.8/lib/python3.9/site-packages/camply/providers/__init__.py", line 6, in <module>
    from .recreation_dot_gov.recdotgov_provider import RecreationDotGov
  File "/nix/store/ppvd9bxs4cb52pm17qfszlwxkbz1221f-python3.9-camply-0.4.8/lib/python3.9/site-packages/camply/providers/recreation_dot_gov/recdotgov_provider.py", line 15, in <module>
    import pandas as pd
  File "/nix/store/my8x1cj6ph7s984wmlw4ikyjmf1vr7ha-python3.9-pandas-1.4.3/lib/python3.9/site-packages/pandas/__init__.py", line 16, in <module>
    raise ImportError(
ImportError: Unable to import required dependencies:
numpy:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/bin/python3.10"
  * The NumPy version is: "1.23.1"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
Perhaps add a `pythonImportsCheckHook = [ "camply" ];` to avoid false-positive builds, even though the issue is in one of the dependencies?
