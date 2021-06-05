From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Sat, 05 Jun 2021 14:28:26 +0000
Message-ID: <125683.rc645997251@nixpkgs.nixlore.dev>
In-Reply-To: <125683.patch.b7749c76715b@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev> <125683.patch.b7749c76715b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#discussion_r645997251
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -441,7 +441,7 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
>      def execute(self, command: str) -> Tuple[int, str]:
>          self.connect()
>  
> -        out_command = "( {} ); echo '|!=EOF' $?\n".format(command)
> +        out_command = "( set -o pipefail; {} ); echo '|!=EOF' $?\n".format(command)

```suggestion
        out_command = "( set -euo pipefail; {} ); echo '|!=EOF' $?\n".format(command)
```

Besides `false | echo ok`, I would expect `false; echo ok` and `echo $undefined` to fail.
Optional variables (unlikely in this use case) can still be used via `${undefined:-}` if necessary.
