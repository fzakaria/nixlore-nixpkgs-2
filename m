From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Wed, 27 Oct 2021 17:27:37 +0000
Message-ID: <142747.rc737693733@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r737693733
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -582,24 +582,37 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
>                      + "'{}' but it is in state ‘{}’".format(require_state, state)
>                  )
>  
> -    def execute(self, command: str) -> Tuple[int, str]:
> +    def _read_line_from_shell(self) -> str:

from following the notifications i see that there are still some changes happening, although i had no time this week to look deeper into all of them.

when you found the good/best working version, i suggest renaming this function. from a function with the current name i would expect that it reads output line by line so i could call it repeatedly (or use it as an iterable generator, which would also be very fancy if it `yield`ed individual lines). but instead, the function blocks until it receives a long string with potentially multiple lines until the last received portion *ends* with a newline (which might not even always be the case?)
