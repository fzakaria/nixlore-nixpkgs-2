From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nose-randomly: fix tests on Darwin
Date: Fri, 13 May 2022 00:19:04 +0000
Message-ID: <149128.rc871907283@nixpkgs.nixlore.dev>
In-Reply-To: <149128.rc871856776@nixpkgs.nixlore.dev>
References: <149128@nixpkgs.nixlore.dev> <149128.rc871856776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149128#discussion_r871907283
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-randomly/default.nix b/pkgs/development/python-modules/nose-randomly/default.nix
> @@ -16,9 +17,10 @@ buildPythonPackage rec {
> [...]
>  
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  checkPhase = if stdenv.isDarwin then ''
> +    # Work around "OSError: AF_UNIX path too long"
> +    TMPDIR="/tmp" nosetests
> +  '' else "nosetests";

TIL! Do you want me to squash back to one commit?
