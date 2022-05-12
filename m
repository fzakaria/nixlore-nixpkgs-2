From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nose-randomly: fix tests on Darwin
Date: Thu, 12 May 2022 21:17:47 +0000
Message-ID: <149128.rc871817436@nixpkgs.nixlore.dev>
In-Reply-To: <149128.rc871366822@nixpkgs.nixlore.dev>
References: <149128@nixpkgs.nixlore.dev> <149128.rc871366822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149128#discussion_r871817436
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-randomly/default.nix b/pkgs/development/python-modules/nose-randomly/default.nix
> @@ -16,9 +17,10 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ numpy nose ];
>  
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  checkPhase = if stdenv.isDarwin then ''
> +    # Work around "OSError: AF_UNIX path too long"
> +    TMPDIR="/tmp" nosetests

Updated.
