From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.vte: fix build
Date: Sun, 02 Oct 2022 18:37:11 +0000
Message-ID: <193930.c1264706849@nixpkgs.nixlore.dev>
In-Reply-To: <193930@nixpkgs.nixlore.dev>
References: <193930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193930#issuecomment-1264706849
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matrix of where vte is working and where not:

✅ musl + x86 + gcc
✅ glibc + x86 + gcc
❌ musl + aarch64 + gcc
❌ glibc + aarch64 + gcc
❌ musl + x86 + clang
✅ glibc + x86 + clang
❌ musl + aarch64 + clang
✅ glibc + aarch64 + clang

aarch64 + gcc9 => missing c++20 support
aarch64 + gcc10|gcc11 => libgcc_s

musl + clang fails for some weird reason where meson thinks the compiler doesn't support the `--std=...`
