From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-runner: Make less flakey
Date: Fri, 22 Oct 2021 09:00:52 +0000
Message-ID: <142498.rc734363041@nixpkgs.nixlore.dev>
In-Reply-To: <142498.rc734360417@nixpkgs.nixlore.dev>
References: <142498@nixpkgs.nixlore.dev> <142498.rc734360417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142498#discussion_r734363041
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -590,13 +590,13 @@ def execute(self, command: str) -> Tuple[int, str]:
> [...]
>          output = ""
> -        status_code_pattern = re.compile(r"(.*)\|\!=EOF\s+(\d+)")
> +        status_code_pattern = re.compile(r"(.*)\|\!=EOF\s+(\d+)", flags=re.DOTALL)
>  
>          while True:
>              chunk = self.shell.recv(4096).decode(errors="ignore")
> -            match = status_code_pattern.match(chunk)
> +            match = status_code_pattern.match(output + chunk)

It will if you have a lot of output
