From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tld: fix on darwin
Date: Sat, 08 May 2021 04:29:57 +0000
Message-ID: <122122.rc628697310@nixpkgs.nixlore.dev>
In-Reply-To: <122122.rc628689090@nixpkgs.nixlore.dev>
References: <122122@nixpkgs.nixlore.dev> <122122.rc628689090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122122#discussion_r628697310
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
> @@ -26,6 +26,10 @@ buildPythonPackage rec {
>      tox
>    ];
>  
> +  preCheck = ''
> +    # these tests require network access, but disabledTestPaths doesn't work
> +    echo > src/tld/tests/test_commands.py

I tried that, but another test file (an `__init__.py`) tries to import it, and fails if you simply delete it.
