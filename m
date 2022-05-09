From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 23:12:07 +0000
Message-ID: <172230.c1121672754@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121672754
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get compile-time errors, such as:

```
In file included from ../src/pulsecore/cpu-x86.c:28:
/nix/store/qlicbgwj6mddbcdcfsqqp7g5fq3rphd1-clang-wrapper-11.1.0/resource-root/include/cpuid.h:11:2: error: this header is for x86 only
#error this header is for x86 only
```

which looks related to being on an M1 Mac.

If we want to try to continue with this version, I would advocate for committing the following:

1. Add `libintl` as a build time and run time dependency (I like unconditionally, but it can also be conditional on Darwin).
2. Disable `oss-output` and `dbus` on Darwin (at least for now)
3. Add `glib` as a build time and run time dependency (so that `gio-2` is available)

That seems to get us past the configuration phase, and then we can try to tackle the compilation (or mark as broken if we can't figure it out).

I suppose we could also continue using 14.2 on Darwin?
