From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: shell_interact does not work
Date: Sun, 11 Dec 2022 12:45:02 +0000
Message-ID: <204871.c1345545297@nixpkgs.nixlore.dev>
In-Reply-To: <204871@nixpkgs.nixlore.dev>
References: <204871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204871#issuecomment-1345545297
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, although it's not terribly user-friendly:

```
nixpkgs $ nix-build -A nixosTests.foo.driver
nixpkgs $ ./result/bin/nixos-test-driver
[...]
node1: Terminal is ready (there is no initial prompt):
[...some more logs]
[I can type commands here:]
$ whoami
root
$ pwd
/tmp
```

Building just `foo` runs the test non-interactively, and using `foo.driverInteractive` puts a Python REPL on stdio so you can't interact with `shell_interact`.
