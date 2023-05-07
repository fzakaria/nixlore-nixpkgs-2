From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Sun, 07 May 2023 15:13:15 +0000
Message-ID: <202935.rc1186870334@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178273896@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178273896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1186870334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/persist-queue/default.nix b/pkgs/development/python-modules/persist-queue/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Don't run MySQL tests, as they require a MySQL server running
> +    rm persistqueue/tests/test_mysqlqueue.py
> +
> +    nose2

Sometimes they are but not always. nose2 is old and deprecated and we don't prefer it.
