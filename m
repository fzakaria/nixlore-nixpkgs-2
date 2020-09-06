From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Sun, 06 Sep 2020 08:10:20 +0000
Message-ID: <93543.rc484038271@nixpkgs.nixlore.dev>
In-Reply-To: <93543.rc483212980@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.rc483212980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r484038271
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pa-ringbuffer
> +, sounddevice
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rtmixer";
> +  version = "0.1.1";

The expressions in the package set are evaluated for all Python versions, thus writing the expression once gives you the possibility to build `python2.pkgs.rtmixer`, `python3.pkgs.rtmixer`, `python37.pkgs.rtmixer`, `pypy.pkgs.rtmixer`, etc.
