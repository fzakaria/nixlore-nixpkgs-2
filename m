From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 30 Apr 2023 21:26:53 +0000
Message-ID: <160923.c1529142777@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1529142777
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as far as I can tell `joplin-desktop` uses `xdg-open`. I can see it on an `strace`, however I can't figure out why Firefox isn't launched and Chromium is used instead.

I did however recently have a `x-www-browser` and symlink `www-browser` script in `PATH` that was being executed. Having this script run an arbitrary command worked but having `firefox URL` in it caused Chromium to launch again.

Right now it looks like, for some reason, Firefox fails to launch and Chromium is used as fallback.
