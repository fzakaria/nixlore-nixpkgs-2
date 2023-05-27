From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add `timeout` option for `wait_for_console_text`
Date: Sat, 27 May 2023 21:59:17 +0000
Message-ID: <234513.rc1208156643@nixpkgs.nixlore.dev>
In-Reply-To: <234513.patch.d1104e2109a8@nixpkgs.nixlore.dev>
References: <234513@nixpkgs.nixlore.dev> <234513.patch.d1104e2109a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234513#discussion_r1208156643
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -855,17 +855,30 @@ def screen_matches(last: bool) -> bool:
> [...]
> +            `timeout` is in seconds.
> +        """
>          with self.nested(f"waiting for {regex} to appear on console"):
>              # Buffer the console output, this is needed
>              # to match multiline regexes.
>              console = io.StringIO()
> +            start = time.time()
>              while True:

Assuming nothing blocks so each iteraction takes negligible time, we could change this loop to have a counter, and not have to measure time.  That would even (maybe?) let us reuse `retry()`.
