From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytimeparse2: init at 1.7.1 python3Packages.mysql-connector: 8.0.29 -> 8.0.33 sqlite3-to-mysql: 1.4.19 -> 2.0.3
Date: Tue, 29 Aug 2023 14:22:15 +0000
Message-ID: <252135.rc1308916417@nixpkgs.nixlore.dev>
In-Reply-To: <252135.rc1308888194@nixpkgs.nixlore.dev>
References: <252135@nixpkgs.nixlore.dev> <252135.rc1308888194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252135#discussion_r1308916417
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytimeparse2/default.nix b/pkgs/development/python-modules/pytimeparse2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # https://github.com/onegreyonewhite/pytimeparse2/blob/e00df7506b6925f2c6a5783e89e9f239d128271a/tox.ini#L36C20-L36C78
> +  checkPhase = ''
> +    runHook preCheck
> +    python tests.py -vv --failfast
> +    runHook postCheck
> +  '';
> +
> +  pythonImportChecks = [ "pytimepase" ];

oh boy, actually two typos. Its `pythonImportsCheck` and not `pythonImportChecks`. This is why it didn't catch the error in the first place.
