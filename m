From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 02 Jan 2022 12:49:43 +0000
Message-ID: <151902.c1003710940@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1003710940
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've "fixed" the VM test by switching to the new Pixman renderer. It's more of a workaround than a fix but we already had to use software rendering before and this should work more reliably for the VM test.

I currently lack time for a more thorough analysis but from a quick test wlroot's TinyWL doesn't seem affected.

> Yikes, this might mean Electron apps may stay broken for a while (especially since we don't build most of those)...

That is indeed really unfortunate... :o
I haven't seen a backport of the fixes yet so they might only land in Chromium 99 (https://github.com/chromium/chromium/commit/dd4c3ddadbb9869f59cee201a38e9ca3b9154f4d and https://github.com/chromium/chromium/commit/a84b79daa8897b822336b8f348ef4daaae07af37). Chromium 99 is scheduled to be released on 2022-03-01 so we should backport the fixes. For Electron apps it's even worse. The next version (Electron 17) should use Chromium 98 so we'd have to wait for Electron 18 (which should be based on Chromium 100 - at least that Chromium release will be only a month later).
