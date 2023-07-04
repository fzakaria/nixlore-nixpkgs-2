From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Tue, 04 Jul 2023 21:34:24 +0000
Message-ID: <165836.c1620769944@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1620769944
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is [this case-block](http://git.savannah.gnu.org/gitweb/?p=autoconf.git;a=blob;f=build-aux/config.sub;h=63c1f1c8b5e2d881e106d8951a11c6c94ae6352b;hb=HEAD#l1742) in config.sub.

Yeah and guess who wrote that? :D
```
 $ git log -G 'validate the OS-kernel combination'
commit 5e531d391852a54e7fab2d8ff55625fca514b305
Author: John Ericson <john.ericson@obsidian.systems>
Date:   Sun Jun 28 15:32:14 2020 +1000

            * config.sub: Properly parse the KERNEL-OS case.

    I previously refactored config.sub to parse 'basic_machine' into
    separate 'cpu' and 'vendor' variables. This is a kindred refactor
    where 'basic_os' (a rename of 'os' when used early on) is now parsed
    into 'kernel' and 'os'.

    Like the previous refactoring, this does make things a bit longer. I
    think the change makes the code easier to understand and more robust,
    so it is worth the cost of a longer script.

    Signed-off-by: Ben Elliston <bje@gnu.org>
```
Lest you think that I am making everyone miserable, before that change it was:
```
 $ ./config.sub aarch64_be-unknown-none-elf
Invalid configuration `aarch64_be-unknown-none-elf': system `none-elf' not recognized
```
My change made it *closer* to parsing, since it was already whitelisting `elf`. Now we just need to finish the job.
