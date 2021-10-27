From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Wed, 27 Oct 2021 18:41:17 +0000
Message-ID: <142747.rc737748566@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc737693733@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc737693733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r737748566
X-GitHub-Login: dasJ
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

It was already done (at least that what I thought) but then I found it breaks the tests I now fix and then the documentation was wrong and so on… so it should now **really** be done.

What would you recommend as a name? It's actually correct imo because it reads a single line from the chardev that connects to the backdoor that is called `shell` but I can see how this generic name is misleading. Maybe something like `_read_line_from_shell_pipe` or something like this?
