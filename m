From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Mon, 27 Feb 2023 22:39:06 +0000
Message-ID: <215345.c1447221922@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1447221922
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I think we should deprecate the practice of assigning static gid/uid to these systemd users altogether

It should be noted that it's *possible* for users like these to need consistent ids between stages 1 and 2. The *only* reason I mention it is because as I've worked on the systemd-initrd networking PR, I found that if `systemd-networkd` had a different id, then it would leave behind some directories in `/run` that would cause stage 2's `systemd-networkd` to fail. This is quite obscure, but it's just hard to know what users to have static ids for because of this. It could be fixed by appending an ids file to initrd during activation after uids/gids have been generated.

> It's good for when you e.g. use impermanence

Shouldn't you just persist the uid/gid map file?
