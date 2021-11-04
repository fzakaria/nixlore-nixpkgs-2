From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 22:55:06 +0000
Message-ID: <143689.rc743257951@nixpkgs.nixlore.dev>
In-Reply-To: <143689.patch.65b34026ba30@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.patch.65b34026ba30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r743257951
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -1,22 +1,14 @@
> -{ lib, python3, groff, less, fetchFromGitHub, fetchpatch }:
> +{ lib, python3, groff, less, fetchFromGitHub }:
>  let
>    py = python3.override {
>      packageOverrides = self: super: {
> -      awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {

`awscrt` is still required and pinned to an older version than is in `nixpkgs`:
https://github.com/aws/aws-cli/blob/29ee73bc7bb1b0538cb315313cf149b5215ee2dc/setup.cfg#L38
https://github.com/NixOS/nixpkgs/blob/3adcef25692be8ed9575d01766c3ab7b1a26f2cb/pkgs/development/python-modules/awscrt/default.nix#L5

So we either need to leave this override in place, patch `awscli2` to be more relaxed about the version of `awscrt`, or ensure updates to both `awscrt` and `awscli2` are in sync (which currently would mean downgrading the package on master).
