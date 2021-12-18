From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Sat, 18 Dec 2021 08:40:32 +0000
Message-ID: <150801.c997170570@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-997170570
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Thanks for pointing the prior work up, it was very helpful!

I added an assertion to ensure that `jitSupport` is not used on older PostgreSQL versions and cherry-picked @thoughtpolice's patch to move bitcode to `$out`. It turned out (as shown in my patch before) it's not necessary to use `clangStdenv` -- PostgreSQL can be compiled with GCC while using `clang` only for bitcode generation. This way we also don't have new `stdenv.cc` references, so https://github.com/NixOS/nixpkgs/commit/8caf52331f6a3d8c1ddaf2aa7fd0530c6c748e0f is not necessary.

I also changed recursion scheme for PostgreSQL to a more widely used `let this = ...; in this`. This allows one to override `postgresql` flags in a friendlier way than it was before, when the derivation effectively looked itself up in the package set.

I'm not sure about tests, because adding them would mean also adding `postgresqlJit` to our package set (we don't build it with JIT by default right now). I did test before that JIT works in exactly the same way @andir's tests do. What do you think @marsam?
