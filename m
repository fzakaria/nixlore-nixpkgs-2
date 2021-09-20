From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Kernels 2021-09-03
Date: Mon, 20 Sep 2021 16:47:10 +0000
Message-ID: <136598.c923098672@nixpkgs.nixlore.dev>
In-Reply-To: <136598@nixpkgs.nixlore.dev>
References: <136598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136598#issuecomment-923098672
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to have broken the hardened kernels, on staging next:
```
$ git bisect run nix-build -A linuxPackages_hardened.kernel
error: 1 dependencies of derivation '/nix/store/3lpsg75rilxw9kv2yk4pdmjamppw5bgd-linux-5.10.62.drv' failed to build
f57a2e0bed20c180aca22dae884c3965d70cb13f is the first bad commit
commit f57a2e0bed20c180aca22dae884c3965d70cb13f
Author: Tim Steinbach <tim@nequissimus.com>
Date:   Fri Sep 3 06:53:20 2021 -0400

    linux: 5.10.61 -> 5.10.62

 pkgs/os-specific/linux/kernel/linux-5.10.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
...
```
source of failure:
```
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
```
