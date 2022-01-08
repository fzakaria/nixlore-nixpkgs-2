From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix #153766
Date: Sat, 08 Jan 2022 13:23:05 +0000
Message-ID: <153866.rc780668625@nixpkgs.nixlore.dev>
In-Reply-To: <153866.patch.adf08444130a@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev> <153866.patch.adf08444130a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866#discussion_r780668625
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -336,6 +338,10 @@ def __init__(
>          self.name = name
>          self.start_command = start_command
>  
> +        if out_dir is None:
> +            out_dir = Path(".").resolve()

I also thought about making the out-dir an optional parameter, defaulting to the PWD. Now the problem I thought of was, if a user runs the driver inside a directory without write-permission. The test-run will fail pretty late i.e. when `screenshot` or `copy_from_vm` is called. I found it nicer to fail as early as possible. The case can occur e.g. when someone does this:
```
nix-build . -A nixosTests.<test>.driver
cd result/bin
./nixos-test-driver
```
Here the result dir is a symlink to the nix store obviously...
