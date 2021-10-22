From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Fri, 22 Oct 2021 12:38:39 +0000
Message-ID: <142560.rc734502940@nixpkgs.nixlore.dev>
In-Reply-To: <142560.rc734499382@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev> <142560.rc734499382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#discussion_r734502940
X-GitHub-Login: dasJ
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

As a "solution" we could split this into two commands:
```python
f"( set -euo pipefail; {command} ); echo "$?" > /.nixos-test-runner-exit-code\n"
"cat /.nixos-test-runner-exit-code"
```

This way we can get rid of the entire matching stuff
