From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Sun, 24 Oct 2021 16:58:10 +0000
Message-ID: <142747.rc735144296@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc735128220@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc735128220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735144296
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,23 +583,44 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
> +                return (-255, output.decode())
> +
> +            # We check if the status code magic appears in the previous
> +            # chunk and the current chunk because it might hit the edge
> +            # (for example when 4094 bytes of output were written, half
> +            # of the status code magic would be in one chunk and the other
> +            # half in the next one).
> +            chunk_to_check = prev_chunk + chunk

I tried `StreamReader` but it's async stuff and I'm not going to implement that.
