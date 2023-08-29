From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Tue, 29 Aug 2023 04:25:53 +0000
Message-ID: <238990.c1696745759@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1696745759
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I can reproduce this issue in a python venv. Global or shell installation works.
* If I install the tkinter globally it works:
```nix
      (python310.withPackages (ps: with ps; [ pandas tkinter ]))
```
* If I install it via venv it fails. I can install other packages such as pandas or Pillow. Only tkinter is failing, hence I think this is a bug.
```nix
      ...
      python310 # only python, venv for packages
      ...
```
```bash
$ >
      python -m venv .venv
      source .venv/bin/activate
```
After that, install tkinter either using requirements.txt or directly using pip.
```bash
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/tkinter/__init__.py", line 37, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ModuleNotFoundError: No module named '_tkinter'
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11.20230827.cf2004a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I am using flakes, nixpkgs revision in lock file is:
```json

    "nixpkgs": {
      "locked": {
        "lastModified": 1693099187,
        "narHash": "sha256-FXCc6OIghv9k4xYOhSMZI6bj7o56S8BJKzKtTKzdUVQ=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "cf2004afe4d4b95a295c63c911e949e40915eedb",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
