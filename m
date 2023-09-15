From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 13:42:20 +0000
Message-ID: <253876.rc1327307952@nixpkgs.nixlore.dev>
In-Reply-To: <253876.r1628985809@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.r1628985809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1327307952
X-GitHub-Login: delroth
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

-1 from me on using faketty in nixos sudo tests. sudo has a bunch of complex logic regarding PTYs and I'm not confident this will be properly exercised anymore with faketty.

IMO if sudo-rs requires it, that's a bug in sudo-rs.
