From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.tensorflow: cleanups
Date: Tue, 16 Nov 2021 23:09:13 +0000
Message-ID: <146285.rc750733885@nixpkgs.nixlore.dev>
In-Reply-To: <146285.patch.12371f83b1e2@nixpkgs.nixlore.dev>
References: <146285@nixpkgs.nixlore.dev> <146285.patch.12371f83b1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146285#discussion_r750733885
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -102,10 +94,10 @@ in buildPythonPackage {
>      (
>        cd unpacked/tensorflow*
>        # relax too strict versions in setup.py
> -      patch -p 1 < ${patch}
> +      patch -p 1 < ${./relax-dependencies.patch}

To make things more overridable one can do
```
foopatch = ./foo.patch;
preConfigure = ''
  patch -p 1 < "$foopatch"
'';
```
