From: "devplayer0" <devplayer0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qemu: init at 0.6.1.0a1
Date: Mon, 09 May 2022 20:25:27 +0000
Message-ID: <171977.rc868420873@nixpkgs.nixlore.dev>
In-Reply-To: <171977.rc867666237@nixpkgs.nixlore.dev>
References: <171977@nixpkgs.nixlore.dev> <171977.rc867666237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171977#discussion_r868420873
X-GitHub-Login: devplayer0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildPythonPackage
> +, fetchurl
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "qemu";
> +  qemuVersion = "7.0.0";

Hmmm good point. I've updated the package in my PR to follow the [capstone bindings](https://github.com/NixOS/nixpkgs/blob/d6240ce11a56c6e9daee6213c93cecd86ba58ea7/pkgs/development/python-modules/capstone/default.nix#L12) which references the main capstone package's `src`. The only issue is that the Python bindings for QEMU seem to have a separate version embedded in [this upstream file](https://github.com/qemu/qemu/blob/master/python/VERSION). The bindings aren't published on PyPI unfortunately.

I also added some of the optional dependencies for the bindings declared in the [upstream `setup.cfg`](https://github.com/qemu/qemu/blob/master/python/setup.cfg#L34).
