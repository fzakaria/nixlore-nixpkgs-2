From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [21.11] llvmPackages_14: 14.0.0rc1 -> 14.0.1
Date: Wed, 04 May 2022 20:19:47 +0000
Message-ID: <171556.c1117855343@nixpkgs.nixlore.dev>
In-Reply-To: <171556@nixpkgs.nixlore.dev>
References: <171556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171556#issuecomment-1117855343
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `git cherry-pick -x <original commit>`, see https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches.

@primeos that is fine, but it is not just one commit, but this list:
```
git cherry-pick -x 1748887ff23 dd8169da3e4 90d9b7c8dc7 f0c2e464685 c9cfbe08995 641c2d3b7b6 790c4f13dd8 5e04d64aed1 7151381aab2 4f3116f7542 2efcc3e297a 6d111cbf615 075c5eb8d39 84dbfa8f970
```
One of those updates other llvm directories besides `14`. Is it okay to submit here (or should it be backed out)? Maybe it should be submitted as `staging`?

EDIT: I think removing these should be acceptable:
- 7a948957d8e17627e36c17f29ab778e0b96b08bb
- ead5e367342221f6174d18430b3854c427ad3198

That leaves us with one change in `pkgs/development/compilers/llvm/update.sh`. I am not in the position to say if those changes are okay for the release branch.
