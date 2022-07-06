From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyuv: backport python3.10 build fix
Date: Wed, 06 Jul 2022 06:10:44 +0000
Message-ID: <180262.rc914448941@nixpkgs.nixlore.dev>
In-Reply-To: <180262.rc914273866@nixpkgs.nixlore.dev>
References: <180262@nixpkgs.nixlore.dev> <180262.rc914273866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180262#discussion_r914448941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyuv/default.nix b/pkgs/development/python-modules/pyuv/default.nix
> @@ -2,13 +2,14 @@
> [...]
>  , libuv
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyuv";
>    version = "1.4.0";
> -  disabled = pythonAtLeast "3.10"; # https://github.com/saghul/pyuv/issues/273
> +  disabled = pythonAtLeast "3.11";

Yes. It fails without a patch.
