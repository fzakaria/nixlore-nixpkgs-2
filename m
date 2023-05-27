From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add `timeout` option for `wait_for_console_text`
Date: Sat, 27 May 2023 22:07:55 +0000
Message-ID: <234513.rc1208159139@nixpkgs.nixlore.dev>
In-Reply-To: <234513.rc1208156643@nixpkgs.nixlore.dev>
References: <234513@nixpkgs.nixlore.dev> <234513.rc1208156643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234513#discussion_r1208159139
X-GitHub-Login: RaitoBezarius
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

Added a variant that reuses `retry`.
