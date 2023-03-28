From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Tue, 28 Mar 2023 12:33:53 +0000
Message-ID: <211172.c1486806541@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#issuecomment-1486806541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of us need to keep around specific versions of nix.
> 
> The recent churn of which Nix versions are or are not in nixpkgs is causing a lot of merge conflicts for us.
> 
> Let's put each version in a separate file, so these churn commits aren't constantly conflicting with nearby lines of code.

I am doing that myself here https://github.com/supersandro2000/nixpkgs/tree/nixos-22.11 with 120 commits on top of stable and rebasing it usually twice or more a week and do not have such problems.

I am using the following commands to rebase:
```
git co nixos-22-11
git rebase origin/nixos-22.11 nixos-22.11
git rebase upstream/nixos-22.11 nixos-22.11
git push --force-with-lease
```

So from my perspective this change is not necessary.

---

Also if we are going to merge this, can we just squash the history together? Having those 2 revert commits makes the history a bit messy.
