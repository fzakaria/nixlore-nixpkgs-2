From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 18:08:17 +0000
Message-ID: <253876.rc1327631938@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1327307952@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1327307952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1327631938
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sudo.nix b/nixos/tests/sudo.nix
> @@ -42,38 +46,70 @@ in
> [...]
> +            { groups = [ "barfoo" 1337 ]; commands = [ { command = "ALL"; options = [ "NOPASSWD" ]; } ]; }
> +            { users = [ "test5" ]; commands = [ { command = "ALL"; options = [ "NOPASSWD" ]; } ]; runAs = "test1:barfoo"; }
>            ];
>          };
>        };
>  
>      nodes.strict = { ... }: {
> +      environment.systemPackages = [ pkgs.faketty ];

PS: That also goes to show that `sudo` doesn't read from or write to the PTY in its current tests, as otherwise either:
- `sudo` would hang waiting for user input that was provided on stdin (via `echo` or such) not the PTY;
- the test driver would break as its line-oriented protocol would be interspersed with `sudo` text output (to the PTY)
