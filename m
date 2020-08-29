From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.9.0-rc2: NixOS stage1 boot does not recognize disk
Date: Sat, 29 Aug 2020 08:11:50 +0000
Message-ID: <96466.c683255202@nixpkgs.nixlore.dev>
In-Reply-To: <96466@nixpkgs.nixlore.dev>
References: <96466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96466#issuecomment-683255202
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first failing commit was https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=61f3b89630973037f67d8e25e5d26e80a51a7b37. I'm not sure why that's mixing `unsigned int` and `u16`, but my C is rusty, might be fine.

Based on that I found a related fix at https://www.mail-archive.com/linux-kernel@vger.kernel.org/msg2268336.html which, while it didn't make it to 5.9.0-rc2, is actually available on master.

So lessons learned are:
* pinpointing the introduction of the problem by bisecting is pretty easy (though time-consuming)
* but check master first :)
