From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add openmp when building with clang
Date: Thu, 10 Sep 2020 18:46:41 +0000
Message-ID: <97630.c690615518@nixpkgs.nixlore.dev>
In-Reply-To: <97630@nixpkgs.nixlore.dev>
References: <97630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97630#issuecomment-690615518
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure why this isn't necessary on Linux.

The default compiler on linux is gcc, on darwin it's clang.

> I'm unsure if pulling in llvmPackages like that is the correct thing

It's no massive sin, it's just in this case instead of making this conditional on `stdenv.isDarwin`, I'd instead test `stdenv.cc.isClang`, because it means if some linux person tries to build this with clang it'll work. Probably.

Or if a darwin person tries to build it with gcc, I guess...
