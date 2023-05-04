From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Thu, 04 May 2023 00:36:20 +0000
Message-ID: <229364.c1533915893@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#issuecomment-1533915893
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough I seem to get the same output if I use the `iverilog` 11.0 binary installed through brew,

```sh
$ iverilog -v
Icarus Verilog version 11.0 (stable) ()
# ...
$ which iverilog
/opt/homebrew/bin/iverilog
$ iverilog source/ivtest/ivltests/br1029a.v
$ ./a.out
a: 0.4  0  0  0
b: 0.5  1  1  1
c: 0.6  1  1  1
d: 2.4  2  2  10
e: 2.5  3  3  11
f: 2.6  3  3  11
a: -0.4  -0  0  0
b: -0.5  -1  0  0
c: -0.6  -1  0  0
d: -2.4  -2  0  0
e: -2.5  -3  0  0
f: -2.6  -3  0  0
$ ./result/bin/iverilog source/ivtest/ivltests/br1029a.v
$ ./a.out
a: 0.4  0  0  0
b: 0.5  1  1  1
c: 0.6  1  1  1
d: 2.4  2  2  10
e: 2.5  3  3  11
f: 2.6  3  3  11
a: -0.4  -0  0  0
b: -0.5  -1  0  0
c: -0.6  -1  0  0
d: -2.4  -2  0  0
e: -2.5  -3  0  0
f: -2.6  -3  0  0
```

E:
Verified same behavior with fresh compile from upstream on aarch64 MacOS.
