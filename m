From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Sun, 16 Jul 2023 21:51:44 +0000
Message-ID: <243642.c1637197794@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1637197794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The library should be stripped. This used to be the case, but changed in one of these commits: [63305d0](https://github.com/NixOS/nixpkgs/commit/63305d00d32e8c743e36155a7d8cd544dc676d5b), [443dfc4](https://github.com/NixOS/nixpkgs/commit/443dfc4b05360794aa0304459177557107274559), [2affd45](https://github.com/NixOS/nixpkgs/commit/2affd455a40a28825f356307ce5bd8fa2f202217)

Prior to those commits, we were shipping a *simply broken* cross-compiler which would produce `glibc`s that were unable to find `libgcc_s` *at all*.  That's why the closures were smaller before those commits -- they were missing essential libraries!
