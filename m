From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 07:53:06 +0000
Message-ID: <166539.c1084223852@nixpkgs.nixlore.dev>
In-Reply-To: <166539@nixpkgs.nixlore.dev>
References: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539#issuecomment-1084223852
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem appears to come from the code below.  Apparently when cross-compiling to *some* platforms, autoconf uses `file` to figure out certain things about the host platform.  

```
mips64*-*linux*)
  # Find out what ABI is being produced by ac_compile, and set linker
  # options accordingly.
...
  test $ac_status = 0; }; then
    emul=elf
    case `/usr/bin/file conftest.$ac_objext` in
```

It does this for most linux-kernel host platforms, including x86_64, mips64el, sparc, and powerpc, but not for aarch64, which is probably why we haven't noticed it before.
