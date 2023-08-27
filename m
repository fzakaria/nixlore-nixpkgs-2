From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miru: init at 4.5.10
Date: Sun, 27 Aug 2023 19:29:20 +0000
Message-ID: <172872.c1694742808@nixpkgs.nixlore.dev>
In-Reply-To: <172872@nixpkgs.nixlore.dev>
References: <172872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172872#issuecomment-1694742808
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4ilyrun Sorry this has languished without getting a proper review.

We can try to get it moving, but unfortunately I'll have to ask you to jump through a few more hoops...:
- You'll need to rebase against nixpkgs master again. It looks like both pkgs/top-level/all-packages.nix and maintainers/maintainer-list.nix have merge conflicts to fix.
- Please update the PR title to match the new version target (it still indicates 2.2.2, but the commit indicates 3.10.6).
- The CI report from your last push indicates at least 2 problems:
    - Your maintainer entry isn't in the right order alphabetically. It looks like you appended it to the end, but it'll need to go in the right spot. At the time I'm writing this, I imagine that means it needs to go between `cyplo` and `dadada`.
    - When you updated the PR to target version 3.10.6, you didn't update the hash/sha256. You'll need to update it to match the new source (and make sure the project still builds/works without needing additional changes).
    
        (You likely didn't notice this problem on your end since you'd already built the 2.2.2 version on your system. Nix uses this hash to look for an existing copy in the store--it won't rebuild if you change the version but leave the hash alone. If you empty the hash string and try to build it, Nix will pull the source again and let you know what the new hash is.)
        
- @onny marked your PR as a draft when he asked you to rebase, which lets reviewers know that the PR needs some work or changes before it's reviewable. Once you make the changes on my list and re-push, please also mark it as ready for review!

(Fair warning: I'm just asking for the things I'm pretty sure you'll need to get this ready for review. Reviewers will likely request at least one more round of changes, if not a few.)
