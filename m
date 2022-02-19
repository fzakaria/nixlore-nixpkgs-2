From: "L0g4n" <L0g4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sat, 19 Feb 2022 18:06:08 +0000
Message-ID: <156739.c1046074302@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046074302
X-GitHub-Login: L0g4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So part of these artifacts where built with a more recent glibc version, it seems. Is the issue fixed when you remove this directory (or run cargo clean, which should have the same effect I think)?

Yes, that's my suspicion, too. It seems some dependencies are just "too new" that are specified in there, I think. No, it is not fixed when I run `cargo clean` before the build. Maybe these issues will resolve when nix gets glibc2.34.

> Also: are you using nix's linker ? check that which cc and which ld point to the store.

No, the are the default ubuntu ones (both are in `/usr/bin`).  `GNU ld (GNU Binutils for Ubuntu) 2.37`
