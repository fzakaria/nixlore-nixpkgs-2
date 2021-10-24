From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Sun, 24 Oct 2021 19:21:20 +0000
Message-ID: <142747.rc735159466@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735159466
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,23 +583,44 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
>          self.connect()
>  
> -        out_command = "( set -euo pipefail; {} ); echo '|!=EOF' $?\n".format(command)
> +        # There is no way to tell when the command exits or which
> +        # exit code it has, so we execute the command, output a special magic
> +        # string afterwards and then the return code.
> +        out_command = (
> +            f"( set -euo pipefail; {command} ); echo '{status_code_magic}' $?\n"

last time we did this sort of thing we did something like this:

```
(
  _stdout=$(mktemp)
  _stderr=$(mktemp)
  trap 'rm $_stdout $_stderr' EXIT
  (set -euo pipefail; {command}) >$_stdout 2>$_stderr
  echo RESULT: $? $(stat -c $_stdout $_stderr)
  cat $_stdout $_stderr
)
```

while that is significant extra wrapping it also obviates the need to check for magic substrings, replies can be handled as having one readable line of header and two known-length data blobs following—any output on stderr immediately signals a failure of the wrapper. though that only works well if commands don't echo gigabytes worth of data on stdout/stderr. :/
