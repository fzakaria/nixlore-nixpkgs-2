From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Mon, 29 Jun 2020 13:34:55 +0000
Message-ID: <91587.c651124467@nixpkgs.nixlore.dev>
In-Reply-To: <91587@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#issuecomment-651124467
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it looks good to me. 

To squash the commits you should do an interactive rebase. If you've never used it before, here's how it works: you need to edit the last 4 commits of your branch history, so run
```
$ git rebase -i HEAD~4
```
This will open a file in your text editor containing the list of the commits and some instructions, you should read them.
You basically want to merge the first three commits into one, giving it a new message and keeping the last one as-is. To do that use `reword` on the first, `fixup` on the next two and leave `pick` on the last one.
When done save, exit the editor and check with `git log -p` if everything is all right.

If you mess up, use [git reflog](https://stackoverflow.com/a/135614) to undo the rebase, otherwise `git push --force`.
