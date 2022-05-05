From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbclient: run tests
Date: Thu, 05 May 2022 07:06:15 +0000
Message-ID: <171591.rc865608147@nixpkgs.nixlore.dev>
In-Reply-To: <171591.rc865502712@nixpkgs.nixlore.dev>
References: <171591@nixpkgs.nixlore.dev> <171591.rc865502712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171591#discussion_r865608147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -1,9 +1,19 @@
> [...]
> +, pytestCheckHook
> +, xmltodict
> +, nbconvert
> +, ipywidgets
>  }:
>  
> -buildPythonPackage rec {
> +let nbclient = buildPythonPackage rec {

It's a big change just before branch-off that has performance implications. It won't surprise me if it will be reverted. Also, when we want to use it we should do that in `buildPython*`.
