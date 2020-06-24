From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Wed, 24 Jun 2020 09:04:27 +0000
Message-ID: <91347.c648695430@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648695430
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I think that might break cross-compiling in some cases. The Go build process needs a compiler during the set-up. There's three 'systems' in the build:

1. The System that builds the compiler.
2. The Host that the compiler will be used on.
3. The Target that the Host's compiler compiles for.

CC is for the System to build the Host compiler. CC_FOR_TARGET is for the Host compiler to build for Target.

Hope that makes it clearer.


I guess alternatively we could remove that part for non-cross compilation, if that's what you mean.
