From: "invokesus" <invokesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 14:03:05 +0000
Message-ID: <110336.rc561903757@nixpkgs.nixlore.dev>
In-Reply-To: <110336.rc561884551@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.rc561884551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561903757
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,12 @@
> +{ lib, buildPythonPackage, isPy3k, pkgs, pytest, pytestrunner, typing }:

The `pkgs.remctl -> remctl` change will cause infinite recursion since the python package is also named `remctl`. We have to explicitly refer to the package from `all-packages.nix`.
