From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchurl` doesn't strip url anchors from the file name of the resulting downloaded file
Date: Fri, 26 May 2023 14:09:40 +0000
Message-ID: <235340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235340
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using a URL like 

`https://example.com/downloads/source.whl#sha256=badc383c686b37b794c493e5d43ea94e056f63849f471ac904f394f19526e693` 

that has a URL-anchor in the URL, results in a downloaded file named 

`source.whl-sha256-badc383c686b37b794c493e5d43ea94e056f63849f471ac904f394f19526e693`

In the build directory, when it should just be

`source.whl`

I.e. `fetchurl` should actually strip the URL parameters.

**Steps To Reproduce**

```shell
$ cat mypypack.nix
{ lib , buildPythonPackage , fetchurl }:
buildPythonPackage {
  pname = "mypypack";
  version = "0.10";
  format = "wheel";

  src = fetchurl rec {
    url = "http://some.host/downloads/mypypack-0.10-py2.py3-none-any.whl#sha256=badc383c686b37b794c493e5d43ea94e056f63849f471ac904f394f19526e693";
    hash = "sha256:" + builtins.head (builtins.match ".*sha256=([a-fA-F0-9]+).*" url);
  };

  doChecks = false;
}


$ nix shell "./#mypypack" --keep-failed
note: keeping build directory '/tmp/nix-build-python3.10-mypypack-0.10.drv-0'
error: builder for '/nix/store/zh6rhns3n13wkwz2q54ravmp9r1ckip8-python3.10-mypypack-0.10.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile or custom buildPhase, doing nothing
       > installing
       > Executing pipInstallPhase
       > /build/dist /build
       > ERROR: You must give at least one requirement to install (see "pip help install")
       > 
       For full logs, run 'nix log /nix/store/zh6rhns3n13wkwz2q54ravmp9r1ckip8-python3.10-mypypack-0.10.drv'.


$ ll /tmp/nix-build-python3.10-mypypack-0.10.drv-0/dist/
-r--r--r-- 1 nixbld1 nixbld 42K May 26 15:54 'mypypack-0.10-py2.py3-none-any.whl-sha256=badc383c686b37b794c493e5d43ea94e056f63849f471ac904f394f19526e693'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235340
