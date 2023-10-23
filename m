From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Mon, 23 Oct 2023 08:34:41 +0000
Message-ID: <259964.c1774691554@nixpkgs.nixlore.dev>
In-Reply-To: <259964@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#issuecomment-1774691554
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais thank you so much for tracking down this circular dependency!  However breaking the chain by taking libgcc from pkgsHostHost adds considerable additional complexity (which really should be explained in the codebase if we go that route -- as it stands this PR doesn't add anything to the code explaining *why* `libgccHostHost` is used, nor why `pkgsHostHost.libgcc` doesn't fix the recursion).

Would you consider this alternative fix?  (Note I am still building it to verify that it works):

- https://github.com/NixOS/nixpkgs/pull/262881

IMHO the alternative adds no extra complexity, and actually makes `libgcc/default.nix` easier to understand.  I have however added the circularity you discovered as a comment there to warn anybody who thinks of changing it back.  I'm a bit suspicious of the original reasoning for using `pkgsBuildHost` instead of `pkgsBuildBuild`; `glibc` is a pretty fast compile and unless you're starting from `bootstrap-files/musl.nix` it's already built anyways.
