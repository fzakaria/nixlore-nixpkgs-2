From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: wrap TOOL and ${targetPrefix}-TOOL if both exist
Date: Sat, 16 Jul 2022 20:42:35 +0000
Message-ID: <181724.c1186287635@nixpkgs.nixlore.dev>
In-Reply-To: <181724@nixpkgs.nixlore.dev>
References: <181724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181724#issuecomment-1186287635
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meson` fails now because `clang` used to be non-working executable and meson assumed CC_FOR_BUILD is not present. But now `clang` works, but `meson` wants `llvm-ar` (and what not) for it. Basically, we export too much from a wrapped for cross-compiler.

I'll try another attempt: reexport everything needed from wrapper without re-exporting unwrapped compiler PATHs.
