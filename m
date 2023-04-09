From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail-riscv-rv32,sail-riscv-rv64: fix build on darwin
Date: Sun, 09 Apr 2023 23:30:24 +0000
Message-ID: <225346.c1501236761@nixpkgs.nixlore.dev>
In-Reply-To: <225346@nixpkgs.nixlore.dev>
References: <225346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225346#issuecomment-1501236761
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add `darwin.sigtool` to the `nativeBuildInputs` for `sail`, but it fails due to trying to sign `.ml` files. Apple’s version of `codesign` bundled with the OS can do that apparently, but `sigtool` only supports signing mach-o binaries.
