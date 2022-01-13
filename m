From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Thu, 13 Jan 2022 03:32:50 +0000
Message-ID: <154308.c1011754684@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1011754684
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's it!

x86_64:
```
$ nix shell nixpkgs#bison
$ bison
bison: missing operand
Try 'bison --help' for more information.
```

qemu-binfmt aarch64:
```
$ nix shell nixpkgs#legacyPackages.aarch64-linux.bison
$ bison
/nix/store/mk6jf2n2bysmgvyl3g3krx1ml8r2b74z-bison-3.8.2/bin/bison: missing operand
Try '/nix/store/mk6jf2n2bysmgvyl3g3krx1ml8r2b74z-bison-3.8.2/bin/bison --help' for more information.
```

Since hydra builds on native hardware, the problem wasn't visible on aarch64.
