From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitcoinlib: fix segfault during tests
Date: Fri, 16 Sep 2022 09:51:24 +0000
Message-ID: <191474.rc972851847@nixpkgs.nixlore.dev>
In-Reply-To: <191474.patch.44b3ce9b9005@nixpkgs.nixlore.dev>
References: <191474@nixpkgs.nixlore.dev> <191474.patch.44b3ce9b9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191474#discussion_r972851847
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace bitcoin/core/key.py --replace \
> -      "ctypes.util.find_library('ssl') or 'libeay32'" \
> +      "ctypes.util.find_library('ssl.35') or ctypes.util.find_library('ssl') or 'libeay32'" \

This change isn't really needed to make the package build, but since the code was updated it felt right to just replace the entire line with the proper path to libssl.
