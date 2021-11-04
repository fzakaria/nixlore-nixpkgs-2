From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 23:29:14 +0000
Message-ID: <143689.rc743270923@nixpkgs.nixlore.dev>
In-Reply-To: <143689.rc743257951@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.rc743257951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r743270923
X-GitHub-Login: davegallant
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

Might make sense to keep it pinned. Looks like [botocore also requires awscrt==0.12.4](https://github.com/boto/botocore/blob/3ff30ef929da20bc83a1f21d1bd3ab6e408648fe/setup.cfg#L9). 

It's 0.12.5 on the [the development branch of botocore](https://github.com/boto/botocore/blob/f272c5b277bc049b221bca40d10ca967d7161dd8/setup.cfg#L11).
