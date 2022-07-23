From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Sat, 23 Jul 2022 15:57:17 +0000
Message-ID: <181943.c1193146708@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1193146708
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more change:

Dropped mingw special case for no-libc build. Before the change we passed both `--without-headers --with-native-system-headers-dir` for no-libc gcc-static builds. This tricked darwin builds to find `sys/sdt.h` and fail `inhibid_libc` builds. Now all targets avoid passing native headers for gcc-static builds.
