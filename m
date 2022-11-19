From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 03:57:43 +0000
Message-ID: <201734.c1320786313@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320786313
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output getting broken now
before
```
nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.dev
"/nix/store/rdn3ky83pa8xz9prqip7mkw7618jjcv3-zlib-aarch64-unknown-linux-gnu-1.2.13-dev"

nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.out
"/nix/store/br4j85mlmiw2qsh2aan1wv7dyz061d80-zlib-aarch64-unknown-linux-gnu-1.2.13"
```


after
 ```
nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.dev
"/nix/store/zdx7909kskhm21l89jg62w0qmmgnqjc4-zlib-aarch64-unknown-linux-gnu-1.2.13"

nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.out
"/nix/store/zdx7909kskhm21l89jg62w0qmmgnqjc4-zlib-aarch64-unknown-linux-gnu-1.2.13"
```


hmm
```
nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.__spliced.hostTarget.dev
"/nix/store/9c7539rzxnjy0630c09pda4nmsp55x80-zlib-aarch64-unknown-linux-gnu-1.2.13-dev"

nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.dev
"/nix/store/zdx7909kskhm21l89jg62w0qmmgnqjc4-zlib-aarch64-unknown-linux-gnu-1.2.13"

nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib
"/nix/store/zdx7909kskhm21l89jg62w0qmmgnqjc4-zlib-aarch64-unknown-linux-gnu-1.2.13"

nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.__spliced.hostTarget
"/nix/store/zdx7909kskhm21l89jg62w0qmmgnqjc4-zlib-aarch64-unknown-linux-gnu-1.2.13"
```
