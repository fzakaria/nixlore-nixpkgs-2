From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs-provided Fish shell breaks Fish's support for software distribution
Date: Fri, 09 Sep 2022 01:33:35 +0000
Message-ID: <190229.c1241401032@nixpkgs.nixlore.dev>
In-Reply-To: <190229@nixpkgs.nixlore.dev>
References: <190229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190229#issuecomment-1241401032
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Graham and I talked about this a little bit, and one potential solution (just brainstorming, really; functionality or lack thereof may make it a nonstarter) might be to make `$__fish_sysconf_dir/conf.d` a symlink to `/etc/fish/conf.d`.

~~Do you mean just setting the sysconf directory to `/etc/fish`? (Don't see how symlinks would come into play.)~~ Oh, I see what you mean -- making the store path a symlink.

Wouldn't this break "backwards" compatibility (moving from a non-Nixpkgs Fish to Nixpkgs Fish without having to move stuff around), though? Furthermore, how would `/etc/fish` be created -- wouldn't it have to be created and owned by root? Maybe Fish handles this already, I'll look into it.
