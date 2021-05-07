From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databases: 0.2.6 -> 0.4.3
Date: Fri, 07 May 2021 23:04:03 +0000
Message-ID: <122125.rc628597589@nixpkgs.nixlore.dev>
In-Reply-To: <122125.patch.89a1f3f03ba5@nixpkgs.nixlore.dev>
References: <122125@nixpkgs.nixlore.dev> <122125.patch.89a1f3f03ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122125#discussion_r628597589
X-GitHub-Login: kalekseev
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

should be fixed by this https://github.com/NixOS/nixpkgs/pull/122126
