From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nightly rustc needs `libz.so.1` to run
Date: Sun, 12 Jul 2020 11:48:59 +0000
Message-ID: <92946.c657211115@nixpkgs.nixlore.dev>
In-Reply-To: <92946@nixpkgs.nixlore.dev>
References: <92946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92946#issuecomment-657211115
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary fix for people who need to use nightly rust right away:
```
export LD_LIBRARY_PATH=`nix eval nixpkgs.zlib.outPath | tr -d '"'`/lib:$LD_LIBRARY_PATH
```
(Don't know if using `nix eval` here is the best solution but that's all I've found)

Of course you'll need `zlib` installed but that's probably already the case.
