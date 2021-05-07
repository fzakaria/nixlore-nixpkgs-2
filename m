From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databases: 0.2.6 -> 0.4.3
Date: Fri, 07 May 2021 23:11:04 +0000
Message-ID: <122125.rc628601149@nixpkgs.nixlore.dev>
In-Reply-To: <122125.rc628597589@nixpkgs.nixlore.dev>
References: <122125@nixpkgs.nixlore.dev> <122125.rc628597589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122125#discussion_r628601149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databases/default.nix b/pkgs/development/python-modules/databases/default.nix
> @@ -4,41 +4,47 @@
> [...]
> -  # some tests are better than no tests
> -  checkPhase = ''
> -    pytest --ignore=tests/test_integration.py --ignore=tests/test_databases.py
> -  '';
> +  disabledTestPaths = [
> +    # imports pymysql.util, which doesn't exist in pymysql>1.0
> +    # https://github.com/encode/databases/issues/330
> +    "tests/test_connection_options.py"

The patch you are pulling isn't merged in aiomysql either, so I consider this issue to still be relevant.
