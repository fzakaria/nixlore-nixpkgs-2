From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: fix builds of dependents on non-x86 Linux
Date: Mon, 28 Mar 2022 12:18:26 +0000
Message-ID: <165992.rc836364936@nixpkgs.nixlore.dev>
In-Reply-To: <165992.patch.6a188241e789@nixpkgs.nixlore.dev>
References: <165992@nixpkgs.nixlore.dev> <165992.patch.6a188241e789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165992#discussion_r836364936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -10,6 +10,11 @@ buildPythonPackage rec {
>      sha256 = "sha256-IE8CQNuJmadJ1jiph7NRhhhD5pI5uBHsPRiBQSw3BqY=";
>    };
>  
> +  # on non-x86 Linux platforms, sip incorrectly detects the manylinux version
> +  # and PIP will refuse to install the resulting wheel.
> +  # remove once upstream fixes this, hopefully in 6.5.2
> +  patches = lib.optional (stdenv.isLinux && !stdenv.isi686 && !stdenv.isx86_64) ./fix-manylinux-version.patch;

```suggestion
  patches = [
    ./fix-manylinux-version.patch;
  ]
```
prevent bit rot.
