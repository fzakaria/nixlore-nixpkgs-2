From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues
Date: Sat, 20 Jan 2024 14:31:49 +0000
Message-ID: <226165.c1902114691@nixpkgs.nixlore.dev>
In-Reply-To: <226165@nixpkgs.nixlore.dev>
References: <226165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-1902114691
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cuda-specific part had been addressed by https://github.com/NixOS/nixpkgs/pull/275947 (again, thanks to rrbutani for highlighting the `gccForLibs` argument and the `NIX_LDFLAGS` order). This can be verified by building jaxlib without ad hoc modifying the ldflags (again, as done in the previous PoC). The general solution for mixing the shared libraries built by toolchains of different age still needs more work (cf. the follow ups in the PR)
