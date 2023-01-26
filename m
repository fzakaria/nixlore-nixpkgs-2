From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Thu, 26 Jan 2023 10:11:09 +0000
Message-ID: <212740.c1404790526@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1404790526
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More related behavior (I'll call nemo windows in time order as nemo1 nemo2 etc):
1. If I launch nemo1 and nemo2 in a short interval, they won't close together when I close one.
2. If I launch nemo1 and wait for about 10 seconds, then launch nemo2, then close nemo1, they are possible to crash. However, closing nemo2 immediately won't, if wait for another 10 seconds, both crashes when closing nemo1 or nemo2.
3. If I launch nemo1, nemo2 and nemo3 in a short interval, then close nemo1, they all will crash.

Again, nemo windows share one pid. So the crash will close all windows.

This was [reported by linuxmint users several years ago](https://forums.linuxmint.com/viewtopic.php?t=287068), but I'm afraid they can't reproduce the bug anymore. Also since other distros can't reproduce this bug, I'd rather believe it's specific to nixos, and maybe because of the wrapper.
