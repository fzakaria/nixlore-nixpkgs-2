From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Tue, 12 Jul 2022 16:08:48 +0000
Message-ID: <146039.rc919154956@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc919044729@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc919044729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r919154956
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -60,16 +68,32 @@ buildPythonPackage rec {
> [...]
>  
> -  pythonImportsCheck = [ "mapnik" ];
> +  configureFlags = [
> +    "XMLPARSER=libxml2"
> +  ];
> +
> +  disabled = isPyPy;
> +  doCheck = false; # doesn't find needed test data files

The current reason why the tests fail is that one of them segfaults. I clarified the message. `fetchSubmodules` is unnecesseray then, I disabled it.
