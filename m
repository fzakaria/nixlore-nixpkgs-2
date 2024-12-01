From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzupdate: timezone is not available on your operating system
Date: Sun, 01 Dec 2024 17:08:44 +0000
Message-ID: <127984.c2510049082@nixpkgs.nixlore.dev>
In-Reply-To: <127984@nixpkgs.nixlore.dev>
References: <127984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127984#issuecomment-2510049082
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it a bit more ergonomic, my config looks like
```nix
environment.shellAliases.tzupdate = "systemctl start tzupdate";
services.tzupdate.enable = true;
```
So running `tzupdate` at the command line has the intended effect (despite the indirection through the one-shot service).

But I don’t know why `services.tzupdate` is better than having a `programs.tzupdate` that does something like
```nix
environment.shellAliases.tzupdate = "timedatectl set-timezone $(${lib.getExe pkgs.tzupdate} --print-only)";
time.timeZone = null;
```
(/cc @doronbehar)
