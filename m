From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocrmypdf 12.3.0: Fails to install on nixpkgs-unstable
Date: Fri, 17 Sep 2021 15:10:21 +0000
Message-ID: <138292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138292
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ocrmypdf in versions <12.4.0 has a dependency on pluggy <1.0, but pluggy in nixpkgs-unstable is 1.0.0 as of 3f44f9d6c5d1e6b111c059be271fa99ccd54d904.

### Steps To Reproduce

1. build ocrmypdf on latest unstable
2. build fails with:
```
       > Processing ./ocrmypdf-12.3.0-py36-none-any.whl
       > Requirement already satisfied: setuptools in /nix/store/1rp4sajaq2gb2cf1s5iqw23l2bj30vlx-python3.9-setuptools-57.2.0/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (57.2.0.post0)
       > Requirement already satisfied: tqdm>=4 in /nix/store/y55h9p5dy2wykn2bli81bfldfzqm95hl-python3.9-tqdm-4.62.2/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (4.62.2)
       > Requirement already satisfied: pdfminer.six!=20200720,<=20201018,>=20191110 in /nix/store/hfhhq4jgiv9k905kr7vxmk4ri4wkrz5s-python3.9-pdfminer_six-20201018/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (20201018)
       > Requirement already satisfied: reportlab>=3.5.66 in /nix/store/gzlq9f9d3v027h3nxaylqz91l4xrqd3m-python3.9-reportlab-3.6.1/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (3.6.1)
       > Requirement already satisfied: pikepdf>=2.10.0 in /nix/store/yz9874kazxh8bq56gw7n0xhr3f913nwc-python3.9-pikepdf-2.16.1/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (2.16.1)
       > Requirement already satisfied: cffi>=1.9.1 in /nix/store/lxigrwzrkz3wk2j06fakslf6zavwddhc-python3.9-cffi-1.14.6/lib/python3.9/site-packages (from ocrmypdf==12.3.0) (1.14.6)
       > ERROR: Could not find a version that satisfies the requirement pluggy<1.0,>=0.13.0 (from ocrmypdf) (from versions: none)
       > ERROR: No matching distribution found for pluggy<1.0,>=0.13.0
```
### Expected behavior
build succeeds

### Additional context

Ocrmypdf as of 12.4.0 has validated that it's compatible with pluggy=1.0: https://github.com/jbarlow83/OCRmyPDF/blob/5629e960b90fd91d5825d13ea977061e65fc3e94/docs/release_notes.rst#v1240

As of 12.5.0, it has a build failure fixed with pikepdf 3.0 (see #137007) on an old python: https://github.com/jbarlow83/OCRmyPDF/blob/5629e960b90fd91d5825d13ea977061e65fc3e94/docs/release_notes.rst#v1250

### Notify maintainers

@kiwi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/npgpi8bip0qsh860rr3z6qrq5iwr04sd-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138292
