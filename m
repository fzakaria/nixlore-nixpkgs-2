From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Thu, 26 Aug 2021 20:52:32 +0000
Message-ID: <134375.c906734622@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#issuecomment-906734622
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still a huge mess: https://github.com/NixOS/nixpkgs/pull/134375/commits

You can try to rebase `git rebase --interactive HEAD~20` (edit last 20 commits) and squash related commits, so you end up with the 2 you want.

But at this point it might be easier to start with a new branch.

checkout upstream (https://github.com/NixOS/nixpkgs/) master, checkout new branch from that (git checkout -b gay), and then cherry pick the good commits (or just copy the changes manually over and commit again). then you can delete your local master (git branch -D master) and copy your good branch to master (haye gay checked out and `git checkout -b master`). then `git push -f`

next time, create a new branch for your contributions instead of changing master ( `git checkout -b your_changes` )

hope that's understandable. feel free to ask if anything is unclear. git can be a bit complicated at first
