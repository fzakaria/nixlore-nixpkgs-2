From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 02 Oct 2022 10:42:45 +0000
Message-ID: <193912.c1264610248@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1264610248
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am not really sure about this. there is a quite [recent PR](https://github.com/zsa/wally/pull/113) on the repo which points out that the wiki is not up2date and referencing old plugdev (which this PR also introduces). The wiki updates you are mentioning are older than the commit. And those are the rules the old package do install.
You are writing that zsa asked you to follow the wiki and create a PR here, is that conversation shareable or was it within an private support ticket/mail conversation? Likely it helps a bit more about the context.
Would be in general more nice to get the rules then "correct" upstream if they deliver a rule-set, that should be correct.

Tho i can confirm that these udev rules do fix zsa training on chrome. With the old rules it was just stuck after pressing the oryx key. 
Flashing (via wally-cli) does work for me with all options, having no rules, having the old ones and having the PR ones.

edit: if we are merging this and as the udev rules here are now just a file for udev rules, and not even referencing a repo, cant we then not just move all of this to the hardware module like [onlykey](https://github.com/NixOS/nixpkgs/tree/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/hardware/onlykey) is doing?  (just a random example). As the `hardware.keyboard.zsa` just ships the rule, its litterally the only job of it, so it looks nicer for me to have both together. But i dont know, maybe another person can leave a comment on that.
