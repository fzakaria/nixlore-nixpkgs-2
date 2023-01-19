From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Thu, 19 Jan 2023 10:42:45 +0000
Message-ID: <211120.c1396769320@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1396769320
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the file output for /bin/bash in bootstrap tools is
(coreutils is still from bootstrapTools at that stage)
```
$ file $(nix build --print-out-paths --impure --expr 'with import ./. { system = "armv7l-linux"; }; stdenv.__bootPackages.stdenv.__bootPackages.coreutils')/bin/bash
/nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools/bin/bash: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, stripped
```
dont know if its correct
