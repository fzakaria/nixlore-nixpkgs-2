From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 28 Apr 2021 16:20:49 +0000
Message-ID: <114828.c828590116@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-828590116
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can do `src = runCommand "${pname}-src}" {} "take just what we need from ${src}";`

That seems like a feasible option. No sure if it's really worth it but at least it would require few extra effort.

> Upstream still aims to support separate builds.

I didn't have that impression so far (they seem to increasingly hard-code paths according to the mono repository layout) but maybe it'll get better?

> If we whitelist the source subdirs as described above to replicate how individual tarballs were combined previously, it should be fine.

Yeah, that should remain fine.

> Well I think there's still good stuff in there even if you do change to this approach?

Not sure - https://github.com/NixOS/nixpkgs/pull/120780/commits/db1ce992c5138426ca3dc430a6bd52d749bf7efb is the relevant diff and might indeed safe some time. I guess we should then replace `src` (and ideally also `sourceRoot` but I don't see an elegant solution without modifying `stdenv.mkDerivation`) with some function that takes a list of relevant subdirectories.

> I'm thinking let's land #111487 next and then redo #120780 in light of this and matching the general normalization I did in that.

Sounds good.

> I'm happy to help out.

Thanks! That would be useful as I'm currently low on time and don't have much motivation to try out different approaches.

Tbh I'm already thinking about removing myself as LLVM maintainer as I was hoping to heavily refactor/modernize (/ incrementally rewrite) `llvmPackages_git` but after our discussion in https://github.com/NixOS/nixpkgs/pull/120506#issuecomment-827295512 I'm no longer too optimistic that this'll really help as we still depend too much on old/ancient LLVM versions and I'm starting to realize that some PRs might indeed want/need to modify all of them (I was hoping that for most PRs it would be enough to fix only the most recent LLVM version but for cross-compiling, etc. this obviously isn't enough).
