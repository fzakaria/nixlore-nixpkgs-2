From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 10 Oct 2022 16:55:08 +0000
Message-ID: <194634.c1273589978@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1273589978
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier today I realized that there have been some changes to `llvmPackages_git` (which this PR uses as a starting point for `llvmPackages_15`) since this PR was opened.

From `master` it's just:
  - [x] #190908; I've rebased this PR to include these changes

From `staging` (i.e. `git log feature/llvm-15..origin/staging  --oneline -- pkgs/development/compilers/llvm/`) currently it looks like:
  - [ ] #186575
    + uses a common patch file
  - [ ] #193636
  - [ ] #185766

AFAICT all of these PRs were merged into `staging` instead of `master` because of rebuild concerns due to affected stdenvs/packages (a constraint this PR doesn't have since we're not bumping `llvmPackages_latest` yet) and not because they depend on other changes in `staging`.

So, we can either replicate the changes above on `llvmPackages_15` in follow up PRs after this package is merged (seems suboptimal), replicate the changes now while still targeting `master` (this is fine for the latter two PRs linked above but may cause a merge conflict for #186575 in `staging` if we want to continue to use a common patch file), or we can replicate the changes now after switching this PR to target `staging` (no merge conflicts).

If potentially causing a merge conflict in `staging` isn't a dealbreaker then the second solution seems best to me; if it is then the latter solution (switching this PR to target `staging`) seems cleanest.

I'm not sure what the convention is here; @lovesegfault do you have any guidance or an opinion?

---

Edit: also #181764; tracking these in the OP now.
