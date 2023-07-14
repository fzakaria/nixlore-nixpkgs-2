From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 07:09:40 +0000
Message-ID: <243367.c1635394473@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635394473
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is going wrong when building libbutl (in between build2's bootstrap and build2 proper):
```
ld64.lld: error: Unable to find framework for -framework CoreFoundation
clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
```
regardless of which clang version I use, even if I add CoreFoundation to `buildInputs`. Late so will mark this as a draft and poke around tomorrow.
