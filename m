From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Mon, 08 May 2023 05:03:29 +0000
Message-ID: <202935.rc1187025988@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178273896@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178273896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1187025988
X-GitHub-Login: huantianad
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

I was able to convert `TakeTheTime` to use `pytest`, but it seems persist-queue uses some `nose2` specific tools, i.e. [`nose2.tools.params`](https://github.com/peter-wangxu/persist-queue/blob/00ed89fa7e241df8d3873c356a48939110f0905b/persistqueue/tests/test_queue.py#L11).
