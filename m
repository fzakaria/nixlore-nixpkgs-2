From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross compilation fixes
Date: Wed, 31 Aug 2022 15:16:40 +0000
Message-ID: <187797.rc959716012@nixpkgs.nixlore.dev>
In-Reply-To: <187797.rc956785958@nixpkgs.nixlore.dev>
References: <187797@nixpkgs.nixlore.dev> <187797.rc956785958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187797#discussion_r959716012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -27,6 +28,14 @@ let
>      patches = [
>        ./tag-date.patch
>        ./setuptools-distutils-C++.patch
> +      # Fix cross compilation of extension modules
> +      # https://github.com/pypa/distutils/pull/173
> +      (fetchpatch {
> +        url = "https://github.com/pypa/distutils/commit/22b9bcf.patch";

Do you have an idea which part of the doc fits this?
