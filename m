From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgccjit: libatomic.a(init.o) has no symbols on macOS Big Sur
Date: Mon, 22 Mar 2021 00:31:03 +0000
Message-ID: <117010.c803691018@nixpkgs.nixlore.dev>
In-Reply-To: <117010@nixpkgs.nixlore.dev>
References: <117010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117010#issuecomment-803691018
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your actual error is
```
ranlib: file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libatomic.a(init.o) has no symbols
```
The errors about Mach-O dylib binary stub are safely ignored:
https://github.com/NixOS/nixpkgs/blob/70b3fa8c121de7be9f96bb7a991e4e9744fbec04/pkgs/development/compilers/gcc/builder.sh#L266-L274

Builds on the Hydra https://hydra.nixos.org/job/nixpkgs/trunk/libgccjit.x86_64-darwin
