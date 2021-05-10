From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dgoss
Date: Mon, 10 May 2021 11:38:15 +0000
Message-ID: <121929.c836589411@nixpkgs.nixlore.dev>
In-Reply-To: <121929@nixpkgs.nixlore.dev>
References: <121929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121929#issuecomment-836589411
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made [some progress](https://github.com/Hyzual/nixpkgs/blob/add-dgoss/pkgs/tools/misc/dgoss/default.nix), `dgoss` functions but there seems to be a problem with `goss` now. `dgoss` will mount the `goss` binary in the docker container and runs commands on it.

```sh
$ dgoss run docker-koel_koel:latest
INFO: Starting docker container
INFO: Container ID: b3f922af
INFO: Sleeping for 0.2
INFO: Container health
INFO: Running Tests
sh: 1: /goss/goss: not found
INFO: Deleting container
$ echo $?
127
```
I don't really understand the "not found" error but I've read that it can happen when a program is dynamically linked and does not find one of its dependencies
```sh
$ file /nix/store/dfwlbfmiv0gwirgv8fg30q9khgklyj0a-goss-0.3.16/bin/goss
/nix/store/dfwlbfmiv0gwirgv8fg30q9khgklyj0a-goss-0.3.16/bin/goss: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2, Go BuildID=aYb05wBua2MWAlvNR52x/TV6N7fhSNIQQnkBNObZX/3iT2WkMy91fJ8iqPNTp-/wTvHO2ox7EijsFLuix5X, stripped
```
