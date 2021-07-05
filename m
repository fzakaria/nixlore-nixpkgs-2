From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_makeself_failing_to_build_on_Hydra:_=E2=80=9CNot_enough_spa?= =?utf-8?q?ce_left_in_/build_(2546273408_KB)_to_decompress_./makeself-test?= =?utf-8?q?.run_(1_KB)=E2=80=9D?=
Date: Mon, 05 Jul 2021 17:49:05 +0000
Message-ID: <110149.c874258128@nixpkgs.nixlore.dev>
In-Reply-To: <110149@nixpkgs.nixlore.dev>
References: <110149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110149#issuecomment-874258128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it really is 31-bit overflow in our default **build-time** `/bin/sh`:
```
$ nix build -f. busybox-sandbox-shell
$ ./result/bin/sh

BusyBox v1.33.1 () built-in shell (ash)

$ test 2845170688 -lt 1; echo $?
0
```
