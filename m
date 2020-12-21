From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use newer libproc.h
Date: Mon, 21 Dec 2020 12:49:41 +0000
Message-ID: <107189.c748957272@nixpkgs.nixlore.dev>
In-Reply-To: <107189@nixpkgs.nixlore.dev>
References: <107189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107189#issuecomment-748957272
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reviewed 4 versions of _libproc.h_:
1. The oldest one from `Libc-825.40.1 on macOS 10.8.5 Source`, which is using in `Libsystem-osx-10.12.6` now.
2. The one from `xnu-3789.70.16 on macOS 10.12.6 Source`.
3. The one from `xnu-6153.81.5 on macOS 10.15.3 Source`, which is identical to the one in `MacOSX10.15.sdk`.
4. The newest one in `MacOSX11.1.sdk`.

They are sequentially adding some macros and functions, and those new functions are maked with suffix like `__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0)`, so I think it's backward-compatible.

I'm building webkitgtk on Darwin with the (3) and success. The (2) should be fine too because it contains `proc_pid_rusage()`. Other builds haven't been tested because building `Libsystem-osx-10.12.6` will cause too much chain 
 rebuilding on my PC.
