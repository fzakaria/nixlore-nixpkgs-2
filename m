From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Mon, 10 Jan 2022 17:51:08 +0000
Message-ID: <154308.c1009176524@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1009176524
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report!

I'll try to reproduce locally. I'm not very familiar with binfmt on nixos. I guess "armv7l-linux" is a binfmt entry foe qemu-arm (32-bit). What does `nixpkgs#legacyPackages.aarch64-linux.bash` do? Should I just try it? Why it's an `aarch64`? I suspect I won't get 32-bit ARM binary.

Do you have a chance extracting
- `tests/testsuite.dir` directory (`--keep-failed` should help)
- full build log (`nix log ...` should help)
out of failed build? It would ease comparing it against successful x86_64 build.
