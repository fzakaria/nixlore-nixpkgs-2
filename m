From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Mon, 06 Feb 2023 19:06:35 +0000
Message-ID: <212762.c1419600557@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1419600557
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I opted to not using a dataset for the `/home/` to still continue using `zfs-mount` automount functionality. Switching to legacy seems to be the only way to avoid the race condition. 

Can the automount functionality and using `legacy` mountpoints be mixed freely? I.e. using `legacy` for `/home`.

This issue can be considered "fixed" for me as I now know what to avoid what the expected errors might be. You can close it if deemed suitable or keep it open for future reference. I suppose this is a quite a major caveat when using the automount functionality of `zfs`.
