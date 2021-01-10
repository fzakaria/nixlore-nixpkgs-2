From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Sun, 10 Jan 2021 22:28:45 +0000
Message-ID: <107382.c757555212@nixpkgs.nixlore.dev>
In-Reply-To: <107382@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#issuecomment-757555212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked https://github.com/NixOS/nixpkgs/pull/79532 kinda does something similar this:

[We copy `${udev}/lib/systemd/network/*.link` into the initrd](https://github.com/NixOS/nixpkgs/pull/79532/files#diff-b636d2e49e098b09a6f1b276ad981f0772cc9f93b23c3d23b3bdff54cd8fb287R207), and also some udev rules related to interface renaming, so the renaming happens early, before interfaces are up (and we don't race with networkd or scripted networking also configuring interfaces).

I feel like we need to copy more of the `.link` files into initrd, and the udev extraRules as well. cc-ing @fpletz, @Ma27, @emilazy and @mweinelt from #79532 for opinions.
