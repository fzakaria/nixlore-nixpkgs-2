From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sat, 05 Mar 2022 17:04:44 +0000
Message-ID: <156096.r900986176@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#pullrequestreview-900986176
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build on EFI enabled RISC-V because the requested EFI linker (`efi-ld=gold`) is unsupported. According to Wikipedia gold only supports x86, x86-64, ARM, PowerPC, TileGX.

~~If there is no particular reason to pick gold over bfd, I suggest passing `-Defi-ld=bfd` instead.~~

Edit: I suggest just removing the option altogether, so it will figure out a suitable default by itself. See comment about changed semantics below as to why this is okay for v250.
