From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-generate-config: add networkmanager to template
Date: Fri, 19 Nov 2021 21:14:30 +0000
Message-ID: <146642.c974476955@nixpkgs.nixlore.dev>
In-Reply-To: <146642@nixpkgs.nixlore.dev>
References: <146642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146642#issuecomment-974476955
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested this when not at a TTY / non-interactive mode?

i added logic for that and tested with
```
$ rm -rf config1 && nix build --expr 'with import ./. {}; (nixos { }).nixos-generate-config' --impure && env - HOME="$HOME" USER="$USER" PATH=$PATH /bin/sh -c './result/bin/nixos-generate-config --dir config1' </dev/null >job.log 2>&1
$ cat job.log
writing config1/hardware-configuration.nix...
writing config1/configuration.nix...
For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.
```
found in https://unix.stackexchange.com/a/23928

EDIT this broke when redirecting to a file like so `>&1`
fixed it in the newest push
~~~
checking interactivity snippet from https://www.py4u.net/discuss/1866090
` my $isa_tty = -t STDIN && (-t STDOUT || !(-f STDOUT || -c STDOUT)) ;`

> First it checks if STDIN is opened to a TTY. If so, check if STDOUT is. If STDOUT is not, it must also neither be opened to a file nor a character special file.
~~~
