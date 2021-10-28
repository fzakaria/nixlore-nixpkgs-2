From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Thu, 28 Oct 2021 09:52:30 +0000
Message-ID: <142747.rc738228796@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc737693733@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc737693733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r738228796
X-GitHub-Login: roberth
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

> tries to write `echo ${PIPESTATUS[0]}\n` into the shell socket which fails when the pipe is broken

This implies that the test runner (python) broke the pipe, which I can only see happening when the test fails or crashes, so breaking the pipe in this direction doesn't need to be considered.
