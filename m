From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: disable python 3.10
Date: Thu, 12 May 2022 01:18:34 +0000
Message-ID: <172632.rc870870711@nixpkgs.nixlore.dev>
In-Reply-To: <172632.patch.06b1d5f96c3b@nixpkgs.nixlore.dev>
References: <172632@nixpkgs.nixlore.dev> <172632.patch.06b1d5f96c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172632#discussion_r870870711
X-GitHub-Login: dotlambda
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

```suggestion
  # https://github.com/bamthomas/aioimaplib/issues/75
  disabled = pythonOlder "3.5" || pythonAtLeast "3.10";
```
