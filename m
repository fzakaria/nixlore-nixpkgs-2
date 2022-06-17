From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Fri, 17 Jun 2022 06:57:45 +0000
Message-ID: <177129.c1158556978@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-1158556978
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this to this commit: c6dd11ca39ac87899c92b13a743f104c31cadb26
```
Revert "gcc: Always pass --enable-shared by default"

This reverts commit https://github.com/NixOS/nixpkgs/commit/8e482321805542e08eaf8819a6ad94ea4ba20370.

Since pkgsStatic.stdenv.cc can only produce static binaries, there's
no reason to include that compilers e.g. libstdc++.so.
```

@alyssais do you know what might be causing this?
