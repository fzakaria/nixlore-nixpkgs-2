From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on how to improve Linux kernel maintenance a bit
Date: Mon, 04 Oct 2021 07:29:54 +0000
Message-ID: <140281.c933219173@nixpkgs.nixlore.dev>
In-Reply-To: <140281@nixpkgs.nixlore.dev>
References: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281#issuecomment-933219173
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just one more detail. For zfs, there is the latestCompatibleLinuxPackages = linuxPackages_5_14; to track the latest kernel version compatible with zfs. It would be really nice to have something like latestCompatibleHardened.

Yeah, I'm aware of that, but I don't think this is useful here. `linuxPackages_latest_hardened` isn't a good idea because this can lead to "silent" downgrades as mentioned in the OP.

Also, this doesn't help when trying to update the "latest compatible version" in question, if no hardened patch is available for a new patch-release we can either delay the upgrade or ignore the hardened kernel.
