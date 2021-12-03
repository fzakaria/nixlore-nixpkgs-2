From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Fri, 03 Dec 2021 23:50:43 +0000
Message-ID: <147596.c985915615@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-985915615
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CajuM, thank you for your help!

1. `boot.kernelModules = [ "binder_linux" ];` was a good hint. I now get less errors than before.

Sadly my android is still stuck in a boot loop. The symlink `/data/user/0 -> /data/data` exists. But the folder `/data/data` does not exist. No clue why, the data mount seems to exist.
`1124 32 0:28 /home/maralorn/.local/share/waydroid/data /disk/persist/var/lib/waydroid/data rw,relatime shared:1 - tmpfs tmpfs rw`

Note: My /var/lib is a tmpfs and /var/lib/waydroid a symlink onto a disk. Maybe this is causing issues?
