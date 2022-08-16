From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 22:37:29 +0000
Message-ID: <186536.c1217240271@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1217240271
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I can only imagine something must have gotten messed up in your repo when I force pushed after incorporating your review comments. Can you please double check that you are on the same git hash and your repo is clean and your `test.nix` matches what you pasted in this issue? I get the same `f20yd1p...` path for my VM with that command too, even when I have my `test.nix` in the repo folder. But even if you were on the old version of the PR, that still doesn't really explain your error.

I checked qemu in both KVM and TCG modes and I can't replicate the problem. I checked another computer too and got the same paths and same working result. Maybe also your home directory has a file with non-ASCII characters or invalid UTF-8 characters somewhere? Can you humor me and try to share a subdirectory with just a blank file in it? It works fine for me with git repos and my home directory, but this might be an issue specific to your filesystem.

Reading [the manpage](https://linux.die.net/man/5/davfs2.conf), you might be able to debug this with `services.davfs2.extraConfig = "debug xml";` to dump out the XML it's allegedly failing to parse into the systemd journal, though I imagine this contains private information.
