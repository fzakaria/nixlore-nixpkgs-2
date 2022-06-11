From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~~Blacklisted kernel modules~~ hardened kernel causes mouse to not function
Date: Sat, 11 Jun 2022 11:06:34 +0000
Message-ID: <177115.c1152900197@nixpkgs.nixlore.dev>
In-Reply-To: <177115@nixpkgs.nixlore.dev>
References: <177115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177115#issuecomment-1152900197
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RobbieGM this sounds similar to issues discussed at https://github.com/NixOS/nixpkgs/issues/161964.

RE: the modules you mention initially, they are filesystem related so I wouldn't expect them to affect peripherals.

RE: the VS code crash, it *may* be related to allocator hardening.  The hardened allocators tend to be stricter than the libc allocator and turn memory allocation "bugs" into application crashes, on the theory that it's better to crash immediately than to risk bugs being used as part of an exploit.  You may use gdb or similar to inspect the coredump, it should tell you what's going on at the time of the crash. If the underlying cause is a "bug" in vscode your only short-term recourse is to disable allocator hardening.
