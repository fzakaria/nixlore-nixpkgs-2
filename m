From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 17 Aug 2025 18:46:49 +0000
Message-ID: <105910.c3194581559@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-3194581559
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jayman2000, thank you for your suggestions! Your detailed commit messages clearly explained your changes, and you even created a POC repo for a potential bug. It is an absolute joy to see a changelog like this!

This PR was one of my first contributions to nixpkgs when I was just starting to learn software engineering. I made multiple mistakes, the biggest being that I combined two features into one PR because both were bothering me. After getting feedback, I split one feature into a separate PR for listing generations. However, this made the discussion on this PR too long for reviewers to read. I am tempted to create a new PR for this remaining feature as well to simplify reviews, but for now, I just pushed the combined changes from @Jayman2000 to this PR. I opted to directly squash them.

How to check differences
To see the difference between the suggestions of @Jayman2000 and this PR, run
```bash
git remote add github-miallo https://github.com/miallo/nixpkgs.git && git fetch github-miallo && \
git remote add codeberg-JasonYundt https://codeberg.org/JasonYundt/nixpkgs-backup.git && git fetch codeberg-JasonYundt && \
git diff codeberg-JasonYundt/nixos-rebuild/switch-generation-proposals github-miallo/nixos-rebuild/switch-generation
```
Only difference to his final suggestions is that this now is changing the correct next release notes instead of the 24.11 ones.

@eclairevoyant, I’m also looking into the -ng script and will try to add this feature there as well. Maybe this would be another reason to consider a merge then?
