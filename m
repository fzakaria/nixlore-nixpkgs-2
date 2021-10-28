From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Thu, 28 Oct 2021 08:24:13 +0000
Message-ID: <142747.rc738151025@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc737693733@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc737693733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r738151025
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

While re-reading the text, carefully trying to describe the semantics in my own words, in order to use that for a good name, i got another question:

what does `not decoded` really mean? does this boil down to an empty string? i did not find an explanation in what cases `decode()` might return a null object
