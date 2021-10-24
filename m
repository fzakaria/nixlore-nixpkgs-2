From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Sun, 24 Oct 2021 14:57:02 +0000
Message-ID: <142747.rc735130747@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735130747
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,23 +583,44 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
> +                output2, status_code_b = chunk_to_check.rsplit(
> +                    status_code_magic_b, maxsplit=1
> +                )
> +                status_code = int(status_code_b.strip())
> +                return (status_code, (output + output2).decode())
> +
> +            output += prev_chunk
> +            prev_chunk = chunk

This could avoid the minimum chunk size assumption by taking something like `chunk_to_check[-max_match_size:]` instead of `chunk`. Also, `prev_chunk` should probably be renamed to something like `search_buffer`.
