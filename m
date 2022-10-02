From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxPython: 4.2.0
Date: Sun, 02 Oct 2022 12:15:23 +0000
Message-ID: <193452.rc985230193@nixpkgs.nixlore.dev>
In-Reply-To: <193452.patch.1fa2f2dd0244@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev> <193452.patch.1fa2f2dd0244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452#discussion_r985230193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
> @@ -32,7 +33,9 @@ in
>  buildPythonPackage rec {
>    pname = "wxPython";
>    version = "4.1.1";
> -  disabled = isPy27;
> +  # wxPython v4.1 doesn't work with Python v3.10
> +  # https://github.com/wxWidgets/Phoenix/issues/2016
> +  disabled = isPy27 || isPy310;

Please use pythonOlder/pythonAtLeast instead.
