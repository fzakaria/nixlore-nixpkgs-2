From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lego fails to bind to port 80 when obtaining certificates via `security.acme`
Date: Sun, 18 Sep 2022 19:48:17 +0000
Message-ID: <191794.c1250375034@nixpkgs.nixlore.dev>
In-Reply-To: <191794@nixpkgs.nixlore.dev>
References: <191794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191794#issuecomment-1250375034
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, and thanks for the bug report. I wrote a test and was able to reproduce this :) It seems both CapabilityBoundingSet and AmbientCapabilities must be set for this to work. The [systemd docs](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#AmbientCapabilities=) hint as to why, stating it is `useful if you want to execute a process as a non-privileged user but still want to give it some capabilities`. I think CapabilityBoundingSet simply limits what capabilities _can_ be used, if allowed, not what ones are explicitly granted.

I'll hopefully have a PR for this and other things tonight.
