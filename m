From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.flask_*: rename
Date: Thu, 24 Aug 2023 07:50:54 +0000
Message-ID: <250993.rc1303943352@nixpkgs.nixlore.dev>
In-Reply-To: <250993.patch.255e674e257f@nixpkgs.nixlore.dev>
References: <250993@nixpkgs.nixlore.dev> <250993.patch.255e674e257f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250993#discussion_r1303943352
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-principal/default.nix b/pkgs/development/python-modules/flask-principal/default.nix
> @@ -1,7 +1,7 @@
>  { lib, buildPythonPackage, fetchPypi, flask, blinker, nose }:
>  
>  buildPythonPackage rec {
> -  pname = "Flask-Principal";
> +  pname = "flask-principal";

Can you double check if keeping the `pname` lowercase still lets us download from PyPI (changing the hash to `lib.fakeHash` to force a download)? It fails for me here, even though the main page of this package on PyPI works regardless (flask-principal 301 redirects to Flask-Principal).
