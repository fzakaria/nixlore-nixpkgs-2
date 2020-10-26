From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 15:23:17 +0000
Message-ID: <101760.c716620236@nixpkgs.nixlore.dev>
In-Reply-To: <101760@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#issuecomment-716620236
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason it can't import lxml.etree from the executable.

Getting the same error running from `nixpkgs-review`. Not sure how to fix this, seems to be a problem with `toPythonApplication`? The binary works fine from a local build.
```
~/nix/nixpkgs/pkgs/development/python-modules/myfitnesspal > nix-build -E '((import <nixpkgs> {}).python3Packages.callPackage (import ./default.nix) { })'
/nix/store/cn5c58igqiblh5dc22d4gl65xi35w9kq-python3.8-myfitnesspal-1.16.1
~/nix/nixpkgs/pkgs/development/python-modules/myfitnesspal > ./result/bin/myfitnesspal
usage: myfitnesspal [-h] [--loglevel LOGLEVEL] {store_password,store-password,delete_password,delete-password,day}
myfitnesspal: error: the following arguments are required: command
```
If anyone would have any hits that would be much appreciated. Not sure if we can create a wrapper for the python env.
