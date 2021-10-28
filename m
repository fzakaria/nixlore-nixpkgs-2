From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Thu, 28 Oct 2021 08:29:54 +0000
Message-ID: <142747.rc738158751@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc737693733@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc737693733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r738158751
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

I have only found one case: this happens which is when the pipe breaks. You then get an empty string (or whatever the type is). The `if not decoded` is there to prevent infinite loops when that happens. We can probably not rescue from that situation anyway (pipe is alredy broken) and returning with parts of the output is preferrable to hanging.

The case with the broken pipe is where `check_return` comes into play. When you don't set it to `False`, `execute()` tries to write `echo ${PIPESTATUS[0]}\n` into the shell socket which fails when the pipe is broken, thus making the broken pipe detectable as opposed to just hanging forever.
