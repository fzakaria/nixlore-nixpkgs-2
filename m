From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-shortuuidfield: init at 0.1.3
Date: Tue, 03 Oct 2023 09:28:16 +0000
Message-ID: <225789.c1744583767@nixpkgs.nixlore.dev>
In-Reply-To: <225789@nixpkgs.nixlore.dev>
References: <225789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225789#issuecomment-1744583767
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems you were trying to merge your fork's master branch into this one. To rebase against `upstream/master`, do the following:
1. Undo the merge: `git reset --hard HEAD~1`
2. Squash the commits together as Sandro suggested (for example with `git rebase -i HEAD~2`)
3. Rebase against upstream/master and force-push the result onto this branch:
   ```
   git fetch upstream
   git rebase upstream/master
   # Resolve merge conflicts
   git push --force-with-lease
   ```
