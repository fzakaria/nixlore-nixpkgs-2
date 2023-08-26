From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codon: 0.16.1 -> 0.16.3 + fixes
Date: Sat, 26 Aug 2023 21:25:09 +0000
Message-ID: <241723.c1694504513@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723#issuecomment-1694504513
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fin444 Aight, I figured it out. They have a [hard-coded call to `g++`](https://github.com/exaloop/codon/blob/4700251416f810f48bacd377a203ce4608e0937f/codon/cir/llvm/llvisitor.cpp#L496) with a [hard-coded set of libraries to link to](https://github.com/exaloop/codon/blob/4700251416f810f48bacd377a203ce4608e0937f/codon/cir/llvm/llvisitor.cpp#L551-L552) and a [hard-coded set of run-time search paths to look into](https://github.com/exaloop/codon/blob/4700251416f810f48bacd377a203ce4608e0937f/codon/cir/llvm/llvisitor.cpp#L481-L494). I've injected the Nix paths for `gcc` and `zlib` with a patch. Now compiling to executable works out of the box.
