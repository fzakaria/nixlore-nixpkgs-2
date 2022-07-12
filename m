From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Tue, 12 Jul 2022 16:09:54 +0000
Message-ID: <146039.rc919156012@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc919044927@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc919044927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r919156012
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -60,16 +68,32 @@ buildPythonPackage rec {
> [...]
> +    export BOOST_PYTHON_LIB="boost_python${"${lib.versions.major python.version}${lib.versions.minor python.version}"}"
> +    export BOOST_THREAD_LIB="boost_thread"
> +    export BOOST_SYSTEM_LIB="boost_system"
> +    export PYCAIRO=true
> +    export XMLPARSER=libxml2
> +  '';
> +
> +  # pythonImportsCheck = [ "mapnik" ];

Not sure why I introduced it, but the current reason is that it just fails. It also fails when I try to import the module by hand. It looks like the necessary files don't get installed. Not sure how to proceed here.
