From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 12:04:39 +0000
Message-ID: <154168.rc791644846@nixpkgs.nixlore.dev>
In-Reply-To: <154168.rc791587250@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.rc791587250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791644846
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
> @@ -22,23 +36,6 @@ def __init__(self) -> None:
>  
>          self._print_serial_logs = True
>  
> -    @staticmethod
> -    def _eprint(*args: object, **kwargs: Any) -> None:
> -        print(*args, file=sys.stderr, **kwargs)
> -
> -    def close(self) -> None:

It wasn't used anywhere internally nor in any test. Maybe a better solution would be to convert logger into a context manager and use that properly
