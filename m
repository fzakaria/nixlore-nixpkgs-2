From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Tue, 10 Nov 2020 03:00:15 +0000
Message-ID: <93368.c724418134@nixpkgs.nixlore.dev>
In-Reply-To: <93368@nixpkgs.nixlore.dev>
References: <93368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368#issuecomment-724418134
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hi!

This update is using parts of #89793, namely the changes needed to build binutils 2.34.

The changes *I think* end up not being a no-op. I'm not positive as to why yet.

Though before delving into that, if it even matters, I'd like people's opinion on the current implementation.

* * *

Here it is successfully building GNU Hello:

```
 ~/tmp/nixpkgs/nixos-unstable $ nix-build -A pkgsCross.or1k.hello
...
 ~/tmp/nixpkgs/nixos-unstable $ file result/bin/hello 
result/bin/hello: ELF 32-bit MSB executable, OpenRISC, version 1 (SYSV), statically linked, not stripped
```

I guess that could mean, @noneucat, that we can move forward into making a crust derivation. As time permits :).
