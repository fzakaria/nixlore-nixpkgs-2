From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Tue, 10 Jan 2023 23:34:16 +0000
Message-ID: <207478.c1378034511@nixpkgs.nixlore.dev>
In-Reply-To: <207478@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#issuecomment-1378034511
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/s22ypd6p0wm9ywhd94fxirvq4bs93d7a-binutils-2.39/bin/ld: /nix/store/llc6m8bn9vw8y3a4smq70ni6iq752qk4-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object

That's a PIE/no-PIE mix. if `nixpkgs`'s toolchain default to -fPIE that would explain why `-no-pie` leads to these. Will send a PR in a minute.
