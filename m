From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Thu, 28 Oct 2021 09:19:35 +0000
Message-ID: <142747.rc738201683@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc737693733@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc737693733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r738201683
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

pipe breaks should already be visible at the `recv` call, shouldn't they? what do you think about putting the check there and then call the function something along the lines `next_newline_closed_block` or something, because this is really what we do. (one might still take such unusual [but correct] names as a hint that the overall design of this function has not reached the ideal state yet although it works for our relevant cases)
