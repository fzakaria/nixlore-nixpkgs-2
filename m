From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchfiles: substitute version for distinfo
Date: Wed, 29 Jun 2022 18:40:12 +0000
Message-ID: <178900.rc910287622@nixpkgs.nixlore.dev>
In-Reply-To: <178900.rc906666380@nixpkgs.nixlore.dev>
References: <178900@nixpkgs.nixlore.dev> <178900.rc906666380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178900#discussion_r910287622
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -60,6 +60,10 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> +  postUnpack = ''
> +    substituteInPlace source/watchfiles/version.py --replace "VERSION = '0.0.dev0'" "VERSION = '${version}'"

huzzah!
