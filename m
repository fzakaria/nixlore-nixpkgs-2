From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Fri, 22 Oct 2021 12:35:58 +0000
Message-ID: <142560.rc734500980@nixpkgs.nixlore.dev>
In-Reply-To: <142560.rc734499382@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev> <142560.rc734499382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#discussion_r734500980
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,24 +582,33 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
> -            chunk = self.shell.recv(4096).decode(errors="ignore")
> -            match = status_code_pattern.match(chunk)
> -            if match:
> -                output += match[1]
> -                status_code = int(match[2])
> -                return (status_code, output)
> +            chunk = self.shell.recv(4096)
>              output += chunk

Ideally we'd want some sort of an incremental matcher, but in my limited testing, it seems like it's not really an issue - outputs don't generally exceed 4k, and even when they do, they don't exceed 8k.
