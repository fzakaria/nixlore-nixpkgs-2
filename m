From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sat, 27 Nov 2021 15:34:59 +0000
Message-ID: <147596.c980644321@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-980644321
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn I noticed in you configuration that `/var/lib/waydroid` has it's owner:group set to root:user, I think it should be root:root, but it may not be relevant. Can you check that `data` is mounted inside the container? `cat /proc/$(pgrep lxc-start)/mountinfo | grep waydroid`. Also inside the container `/data/user/0` should point to `/data/data`, can you chack that it's not dangling? `sudo waydroid shell` should give you a shell.
