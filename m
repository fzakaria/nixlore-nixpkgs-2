From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Thu, 03 Dec 2026 01:04:42 +0000
Message-ID: <107251.c7363924187@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-7363924187
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Ported onto master and built on x86_64-linux:
- `makeBinaryWrapper` doesn't expand `${GNUTAR_REPRODUCIBLE:+…}`, so the flag is passed literally and `tar --version` fails with `tar: invalid option -- '$'` (master's `versionCheckHook` then fails the build).
- Prepending flags breaks old-style bundled options, which `_defaultUnpack` uses: `tar --mtime=@315532800 --owner=0 --group=0 --numeric-owner --sort=name xf - < x.tar` exits 2 with "You must specify one of the '-Acdtrux'…".
