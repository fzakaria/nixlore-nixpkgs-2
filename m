From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 04 Aug 2021 20:28:57 +0000
Message-ID: <125979.rc682936306@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc682915956@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc682915956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r682936306
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -965,6 +951,28 @@ def serial_stdout_off() -> None:
> [...]
> +                if nargs is not None and (nargs.isdigit() or nargs in ["*", "+"]):
> +                    default = os.environ[envvar].split()
> +                else:
> +                    default = os.environ[envvar]
> +        if required and default:
> +            required = False
> +        super(EnvDefault, self).__init__(
> +            default=default, required=required, nargs=nargs, **kwargs

unfortunately putting a newline there seems not supported by `argparse` without further ado.

```console
vlans="1 2" startScripts="nixos/lib/test-driver/test-driver.py nixos/lib/test-driver/test-driver.py nixos/lib/test-driver/test-driver.py" nixos/lib/test-driver/test-driver.py --help
usage: nixos-test-driver [-h] [-K] [-I] [--start-scripts [START-SCRIPT [START-SCRIPT ...]]] [--vlans [VLAN [VLAN ...]]] testscript

positional arguments:
  testscript            the test script to run

optional arguments:
  -h, --help            show this help message and exit
  -K, --keep-vm-state   re-use a VM state coming from a previous run
  -I, --interactive     drop into a python repl and run the tests interactively
  --start-scripts [START-SCRIPT [START-SCRIPT ...]]
                        start scripts for participating virtual machines (default from environment: ['nixos/lib/test-driver/test-driver.py', 'nixos/lib/test-driver/test-driver.py', 'nixos/lib/test-driver/test-driver.py'])
  --vlans [VLAN [VLAN ...]]
                        vlans to span by the driver (default from environment: ['1', '2'])
```
