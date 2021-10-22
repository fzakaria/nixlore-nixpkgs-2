From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Fri, 22 Oct 2021 12:49:41 +0000
Message-ID: <142560.rc734511251@nixpkgs.nixlore.dev>
In-Reply-To: <142560.patch.5ff307939be8@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev> <142560.patch.5ff307939be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#discussion_r734511251
X-GitHub-Login: Synthetica9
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

Also, is there a reason we are no longer ignoring errors?
