From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_*.clang-unwrapped: make scan-build work
Date: Wed, 05 Feb 2025 20:11:01 +0000
Message-ID: <144302.c2637925219@nixpkgs.nixlore.dev>
In-Reply-To: <144302@nixpkgs.nixlore.dev>
References: <144302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144302#issuecomment-2637925219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redid the entire change on current nixpkgs and also made `scan-build-py` work (which is trivial). The change for `scan-build` is more conservative now and relies on an impure `perl` to avoid closure size concerns. I think we should probably integrate scan-build into clang-tools in the future to solve this. (Or add a `perl` output to clang, but ugh…)
