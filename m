From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyu2f: 0.1.4 -> 0.1.5a
Date: Tue, 27 Apr 2021 19:20:17 +0000
Message-ID: <120904.rc621524993@nixpkgs.nixlore.dev>
In-Reply-To: <120904.rc621512711@nixpkgs.nixlore.dev>
References: <120904@nixpkgs.nixlore.dev> <120904.rc621512711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120904#discussion_r621524993
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -1,34 +1,35 @@
> [...]
> -  postPatch = lib.optionalString stdenv.isLinux ''
> -    rm pyu2f/tests/hid/macos_test.py
> -  '';
> -
>    propagatedBuildInputs = [ six ];
>  
> -  checkInputs = [ pytest mock pyfakefs unittest2 ];
> +  checkInputs = [ mock pyfakefs pytest unittest2 ];

If you're effectively restricting build to python3 (as you seem to be implicitly doing), then it'd be worth removing ``mock`` as well. Might also be worth an explicit ``disabled = pythonOlder "3.3"``?
