From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: don't build shared libs
Date: Tue, 15 Mar 2022 18:05:15 +0000
Message-ID: <163698.c1068295325@nixpkgs.nixlore.dev>
In-Reply-To: <163698@nixpkgs.nixlore.dev>
References: <163698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163698#issuecomment-1068295325
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking LLVM statically seems like it would always be the right thing to do for libraries that expect to be loaded dynamically.  LLVM seems very unwilling to share address space with other instances of itself.  But I think that would be a separate change from this PR.
