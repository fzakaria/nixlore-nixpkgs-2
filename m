From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.s3transfer: ignore test_compat on darwin
Date: Thu, 20 Jan 2022 22:08:53 +0000
Message-ID: <155896.rc789187949@nixpkgs.nixlore.dev>
In-Reply-To: <155896.patch.3c258a53e159@nixpkgs.nixlore.dev>
References: <155896@nixpkgs.nixlore.dev> <155896.patch.3c258a53e159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155896#discussion_r789187949
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
> @@ -1,13 +1,5 @@
> [...]
> -, fetchFromGitHub
> -, mock
> -, pytestCheckHook
> -, pythonOlder
> -, wheel
> -}:
> +{ lib, botocore, buildPythonPackage, docutils, fetchFromGitHub, mock
> +, pytestCheckHook, pythonOlder, stdenv, wheel }:

Why rearrange the args..? I think the one-per-line form is generally favoured these days because it leads to fewer merge conflicts.
