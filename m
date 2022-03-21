From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.wasi32.llvmPackages_{13,14}.libcxxabi: drop unappliable patch
Date: Mon, 21 Mar 2022 14:46:13 +0000
Message-ID: <165085.c1073990274@nixpkgs.nixlore.dev>
In-Reply-To: <165085@nixpkgs.nixlore.dev>
References: <165085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165085#issuecomment-1073990274
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Testing llvm 8 (where this was first introduced) on master (`nix-build -A pkgsCross.wasi32.llvmPackages_8.libcxxabi.all`) errors out early complaining about compiler not being able `to compile a simple test program`.  Curious.
* Testing 9-14 all build successfully without this patch
* Probably should remove from `git` variant as well (regardless of other versions, if we're unsure), since it's 13+.

Commit dropping all these patches (other than 8, since 1)presumably it fixed something for 8 back when it was introduced and 2)it doesn't build presently so can't test if it's needed for a successful build): f924715b26761385b200116ad590ccfaa537fea3
