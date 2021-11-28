From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Draft: ghc: Make GHC more robust on AArch64/Darwin
Date: Sun, 28 Nov 2021 17:14:18 +0000
Message-ID: <138070.c981120095@nixpkgs.nixlore.dev>
In-Reply-To: <138070@nixpkgs.nixlore.dev>
References: <138070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138070#issuecomment-981120095
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I almost forgot about this PR, but ended up doing roughly the same changes in <https://github.com/NixOS/nixpkgs/pull/147260/commits/17b8b5a4dc5a49d83d508cb66c6ac2f0bb9fa39b>. This indeed solves the LLVM-related confusion when compiling GHC and also makes it more robust in general (e. g. the GHC LLVM no longer leaks into the `llvm-hs` build).

Additionally I've taken the opportunity to pass `OTOOL` and `INSTALL_NAME_TOOL` which solves the issues we had at some point on darwin more cleanly.

Currently still waiting on the rebuild, but looking good so far. Will be merged as part of #147260, but I'm not quite sure if we can backport it to 21.11.
