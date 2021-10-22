From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Fri, 22 Oct 2021 13:01:43 +0000
Message-ID: <142560.rc734520319@nixpkgs.nixlore.dev>
In-Reply-To: <142560.rc734511251@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev> <142560.rc734511251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#discussion_r734520319
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -583,24 +582,33 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
>          self.shell.send(out_command.encode())
>  
> -        output = ""
> -        status_code_pattern = re.compile(r"(.*)\|\!=EOF\s+(\d+)")
> +        output = b""
>  
>          while True:
> -            chunk = self.shell.recv(4096).decode(errors="ignore")

It shouldn't be necessary if we can no longer end up on a character boundary.
