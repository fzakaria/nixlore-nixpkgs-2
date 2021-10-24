From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Sun, 24 Oct 2021 14:58:29 +0000
Message-ID: <142747.rc735130900@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735130900
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,23 +583,44 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
>                  )
>  
>      def execute(self, command: str) -> Tuple[int, str]:
> +        status_code_magic = "|!=EOF"

I like the trick used in HTTP chunked encoding. If you use a sufficiently long random string, the probability of a false positive is effectively zero.
