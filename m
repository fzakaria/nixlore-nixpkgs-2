From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 12 Apr 2022 13:30:07 +0000
Message-ID: <168213.c1096731434@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1096731434
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the word "support" is really misleading here.
> 
> It's an unfortunate quirk of the English language where the same word is used to describe both (a) the burden of assisting users on a given platform and (b) merging changes which allow compilation to succeed on a platform. I wish we had different words for these two things, all I want is the latter, so these changes don't have to be kept out of tree where they will get merge-conflicted by every treewide or typo on an adjacent line.

I do mean support in the latter sense: This still means that you have to *keep* it working, check for regressions, maintain or add platform specific workarounds, …

A recipe against this can be having actual downstream users that complain when things break – and probably also keeping expectations low until we know we can pull it off.

> Maybe for Darwin or something equally weird (windows?).

That's true. Darwin is an incredible pain compared to e.g. `aarch64-linux` where the problems are usually limited to wrong wordsize assumptions or similar things.

> But I really don't see things this way for cases like mips64-linux and powerpc64el-linux where 95%+ of the changes involve adding another line to (the nixlang equivalent of) an existing "switch(architecture) { ... }" block. The rest are one-liners or else (like #166879) fix legitimate bugs that x86_64/aarch64 were unaffected by due to a lucky quirk.

Adding a conditional fix for a platform is easy, but it's hard to maintain: It's often difficult to tell whether it is still necessary after an update, people updating the expression often lack the hardware to investigate; In short the risk I was alluding to are bitrot and subsequent regression of the platform support.

> I bristle a bit at this.

I'm not saying that this sentiment is rational, but due to this hype more people have at least played around with the `riscv64` cross-toolchain or spun something up in an emulator than is the case for more serious platforms (at least that's my impression in the context of nixpkgs).

> if I'm lucky I have access to hardware to test it

Sadly on classic powerpc big endian it seems, don't remember whether you wanted to tackle that.
