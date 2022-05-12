From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: disable python 3.10
Date: Thu, 12 May 2022 01:21:17 +0000
Message-ID: <172632.rc870871694@nixpkgs.nixlore.dev>
In-Reply-To: <172632.rc870870711@nixpkgs.nixlore.dev>
References: <172632@nixpkgs.nixlore.dev> <172632.rc870870711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172632#discussion_r870871694
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -15,6 +17,9 @@
>  buildPythonPackage rec {
>    pname = "aioimaplib";
>    version = "0.9.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.5" || pythonAtLeast "3.10";

The `setup.py` file already indicates it supports from 3.5 to 3.9 (or at least there is no explicit support for 3.10). Is it necessary to also point this issue?
