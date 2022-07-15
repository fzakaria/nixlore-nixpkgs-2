From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: build on darwin
Date: Fri, 15 Jul 2022 00:08:54 +0000
Message-ID: <181432.c1185040153@nixpkgs.nixlore.dev>
In-Reply-To: <181432@nixpkgs.nixlore.dev>
References: <181432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181432#issuecomment-1185040153
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it's okay to mark it as not broken because just installing it with nix-env is still failing. 

Well, if it is still broken even after your fixup, you should keep it broken, I believe.

> The users must modify the stdenv to build it. And I don't understand why @AndersonTorres moved `stdenv` from argument to let-in expression. 

Redundancy.
Zig is built via llvm/clang, and including an `stdenv` when the only thing `stdenv` was being used was to set `meta.broken` looks awkward to me. I asked if there was any subtle reason to do this, and obtaining a negative answer, I proposed to change stdenv to the `llvmPackages` one.

> Is this for ensuring LLVM13? I don't know why the current package definition runs without specifying LLVM versions.

Usually a specific version or flavor of an input is specified in `all-packages.nix`.

----------

Nonetheless, your patch is still failing on Ofborg Darwin.
