From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 17:59:51 +0000
Message-ID: <253876.rc1327624670@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1327307952@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1327307952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1327624670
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

sudo-rs does not require it.  As mentioned in the relevant commit message, it's a workaround for a bug in NixOS' test driver: if any application writes to the controlling PTY, that gets directly into the virtual terminal the test driver uses, where it expects to read in a base64-encoded string.

The exact same bug hit sudo's tests too, and was worked-around by @Ma27 in f5b67f3b27bcd60a15a72384faaa93266d12fff9, by setting `lecture="never"`.  It's obviously extremely brittle, as the “fix” will break again if `sudo` ever prints other things to the PTY.
