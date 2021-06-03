From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Thu, 03 Jun 2021 09:12:45 +0000
Message-ID: <125372.rc644626555@nixpkgs.nixlore.dev>
In-Reply-To: <125372.patch.fd739c4dee12@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev> <125372.patch.fd739c4dee12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#discussion_r644626555
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -455,6 +456,15 @@ def execute(self, command: str) -> Tuple[int, str]:
>                  return (status_code, output)
>              output += chunk
>  
> +    def shell_interact(self) -> None:
> +        """Allows you to interact with the guest shell
> +
> +        Should only be used during test development, not in the production test."""
> +        self.connect()

```suggestion
        self.connect()
        self.log("Terminal is ready (there is no prompt):")
```
```
