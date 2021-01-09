From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Sat, 09 Jan 2021 17:25:26 +0000
Message-ID: <107497.c757338904@nixpkgs.nixlore.dev>
In-Reply-To: <107497@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#issuecomment-757338904
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @poettering decided we only need a limited number of inodes in our /tmp,
so why not limit that for every systemd user? That makes medium-sized nix
builds impossible so this commit restores the old behaviour which is the
kernel default of half the number of physical RAM pages which does not
seem too unreasonable to me.

Let's not be aggressive towards Lennart. We're not the first downstream to have to undo this https://github.com/coreos/fedora-coreos-config/pull/685, and in nixos alone our `systemd` expression undoes a lot of stuff :grin: 
They've since increased it to 50% which is similar to what this PR itself does https://github.com/systemd/systemd/pull/16576.
