From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 24 Oct 2022 06:14:23 +0000
Message-ID: <171680.c1288470342@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1288470342
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have did a quick research, and the result is "better safe than sorry".

ZFS corruption seem caused by either using swap on ZFS (which is not a good idea, see https://github.com/openzfs/zfs/issues/7734) or hibernating and importing a pool before resume/swap  (https://github.com/openzfs/zfs/issues/12842#issue-1077802751 https://github.com/openzfs/zfs/issues/12842#issuecomment-1030760929).

I do not think that my first implementation is a good way to "fix" it because would require users to overwrite their `kernelParams` if they want to hibernate, so I created a new option (`allowHibernation`) that defaults to `false` and do the same job.
