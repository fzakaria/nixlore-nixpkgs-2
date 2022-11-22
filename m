From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added dependency to systemd
Date: Tue, 22 Nov 2022 10:37:52 +0000
Message-ID: <199425.c1323462796@nixpkgs.nixlore.dev>
In-Reply-To: <199425@nixpkgs.nixlore.dev>
References: <199425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199425#issuecomment-1323462796
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bakes the path to systemd into nixos-enter at nixos-enter's build time.  I'm worried that the path to system might change between nixos-enter's build time and its run time -- for example, if the user updates channels in the install environment.

Instead of changing PATH and finding systemd-tmpfiles with a PATH lookp, consider specifying the full path to systemd-tmpfiles as `$system/sw/bin/systemd-tmpfiles` .  This follows the convention used elsewhere in nixos-enter, which includes the ability to set $system via the --system flag.

Also, it would be great to have a test that could have caught this.  I appear to have somehow neglected to submit the tests linked in https://github.com/NixOS/nixpkgs/issues/39140#issuecomment-589905207 (oops!), but they would not have caught this problem because the nixos-installer has a PATH that will find a systemd-tmpfiles in the chroot.  It's the users trying to install from environments like Kimsufi's rescue environment that were exposed to this error.  But setting up a new installer test from a wierd but realistic environment is ~1000x more work than just making this fix, so don't let that block merge of this PR.

Thanks for fixing this!
