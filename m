From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 13 Mar 2024 19:55:05 +0000
Message-ID: <248547.c1995580907@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1995580907
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On macOS, shared libraries are referenced via absolute path by nix built executables, therefore they would not be affected ...

So this isn't directly related to the current issue, which is that "nixpkgs with `LD_LIBRARY_PATH`" (on platforms which use it) are "broken" (in the sense that it breaks our mechanism for pinning versions of libraries, which for the moment is `DT_RUNPATH`).

> Which has something called [ld-floxlib](https://github.com/flox/flox/blob/293625693b11ec74ef78520c485c2943162f9b44/pkgdb/src/ld-floxlib.c#L2) which uses LD_AUDIT to achieve similar semantics as what this PR is trying to

Nice, thanks! Is this the same approach as described in https://hpc.guix.info/blog/2020/05/faster-relocatable-packs-with-fakechroot/?
