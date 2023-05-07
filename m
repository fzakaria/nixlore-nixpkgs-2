From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-python-libraries should use PyPI for determining latest versions
Date: Sun, 07 May 2023 00:13:44 +0000
Message-ID: <230424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230424
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Almost half of Nixpkgs's Python library packages use `fetchFromGitHub` as their source. When `update-python-libraries` handles such packages, it checks the list of formal releases on GitHub for the latest version number. However, it's not uncommon for Python developers to treat making a GitHub release as an afterthought; publishing to PyPI is the important thing. This results in Nixpkgs missing out on automated version updates that we could be getting if we checked PyPI in all cases.

### Steps To Reproduce
A representative example (from recent r-ryantm logs, not one I specifically need updated):
1. Compare https://github.com/marshallward/f90nml/releases to https://pypi.org/project/f90nml/#history
2. Observe that https://github.com/marshallward/f90nml/releases/tag/v1.4.3 is available for us to fetch from if we had the actual latest version number from PyPI

### Expected behavior

I propose that `update-python-libraries` always look to PyPI to find the latest version number of a Python library. When a derivation uses a fetcher other than `fetchPypi`, it would have to infer the correct name to use—I think we should check for a field like `meta.pypiName` (naming suggestions welcome) on the derivation and use `pname` as a default if one isn't specified. Optionally GitHub-based derivations could fall back to checking releases there if the PyPI check fails.

### Notify maintainers

@FRidh @mweinelt @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230424
