From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Mon, 11 Apr 2022 16:08:27 +0000
Message-ID: <167838.rc847503209@nixpkgs.nixlore.dev>
In-Reply-To: <167838.patch.dbc95f15b8da@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev> <167838.patch.dbc95f15b8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838#discussion_r847503209
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -526,10 +526,14 @@ def execute(
> [...]
> +        # Always run command with shell opts
> +        command = f"set -euo pipefail; {command}"
> +
>          if timeout is not None:
> -            command = "timeout {} sh -c {}".format(timeout, shlex.quote(command))
> +            command = f"timeout {timeout} sh -c {shlex.quote(command)}"
> +
> +        out_command = f"({command}) | (base64 --wrap 0; echo)\n"

By always wrapping in `sh -c` instead of wrapping in `( )` (which is also a subshell), we can avoid ill-formed commands from doing an accidental shell injection, causing weird problems, which might even go undetected.

```suggestion
        out_command = f"{timeout_str} sh -c {shlex.quote(command)} | (base64 --wrap 0; echo)\n"
```

where `timeout_str` is initialized appropriately.
