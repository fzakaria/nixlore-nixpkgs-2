From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 08:04:42 +0000
Message-ID: <125885.c855357566@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855357566
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find! It might just be debug info. I think we might need to modify `buildRebar3` and `buildMix` to strip ELF/DWARF binaries in `/priv`, because I don't think the default builder looks there, see [`stripDebugList`](https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase). It could also be a linux/darwin difference, I'll test some NIF-containing derivations on linux.
