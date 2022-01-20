From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Detecting dependencies in optimised binaries fails when using a custom Nix store prefix
Date: Thu, 20 Jan 2022 22:25:56 +0000
Message-ID: <155947.c1017981212@nixpkgs.nixlore.dev>
In-Reply-To: <155947@nixpkgs.nixlore.dev>
References: <155947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155947#issuecomment-1017981212
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://godbolt.org/z/zEaneoq7q, there is the movabs instruction with a constant
```
>>> bytes([0x6c, 0x65, 0x7a, 0x61, 0x62, 0x2d, 0x64, 0x7a])[::-1]
b'zd-bazel'
```
as described above.

Having things like that would be big bummer for hash rewriting. cc https://github.com/NixOS/rfcs/pull/17
