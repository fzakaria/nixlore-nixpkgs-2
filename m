From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-runner: Make less flakey
Date: Fri, 22 Oct 2021 08:57:23 +0000
Message-ID: <142498.rc734360417@nixpkgs.nixlore.dev>
In-Reply-To: <142498.patch.70ac98ab5d6a@nixpkgs.nixlore.dev>
References: <142498@nixpkgs.nixlore.dev> <142498.patch.70ac98ab5d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142498#discussion_r734360417
X-GitHub-Login: roberth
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

Will `output` grow big?
A sliding window would be good, though same needs to be said about `output += chunk`.
