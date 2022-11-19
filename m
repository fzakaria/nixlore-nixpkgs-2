From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rsa: update and fix tests
Date: Sat, 19 Nov 2022 09:21:14 +0000
Message-ID: <201465.rc1027062429@nixpkgs.nixlore.dev>
In-Reply-To: <201465.patch.867c3f3cb63e@nixpkgs.nixlore.dev>
References: <201465@nixpkgs.nixlore.dev> <201465.patch.867c3f3cb63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201465#discussion_r1027062429
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
> @@ -1,36 +1,47 @@
> [...]
> +  ];
> +
>    propagatedBuildInputs = [ pyasn1 ];
>  
> -  preConfigure = lib.optionalString (isPy3k && pythonOlder "3.7") ''
> +  checkInputs = [
> +    mypy
> +    pytest-cov

PLease patch out the coverage parts. This doesn't add value for us.
