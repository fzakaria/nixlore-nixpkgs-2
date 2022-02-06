From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Sun, 06 Feb 2022 07:41:02 +0000
Message-ID: <147639.c1030770321@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-1030770321
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hijacked this PR but the main reason I'm building my own systemd is that my pid1 sometimes crashes when upgraded on one machine due to #147103, and that seems worth the trouble even if the conditions to hit the crash are probably not that common (for me it happens because of some udev thing wants to umount dvds on upgrade for some reason, and systemd gets lost in the dependency tree). It's double the pain when services like hostapd get stopped before the crash and physical access is awful, I'm not taking the risk that it happens again. But once again I'm on unstable and can keep rebuilding systemd until 250 gets in, so I don't really care.
#147354 (the PR I originally made back in nov to fix that) was waiting for the fix to be backported in systemd-stable forever, and by the time 249.8 got released we had this other PR waiting for it with additional patches for confinement tests so I preferred to continue here instead.

Anyway yes, there's no way to be certain it won't break something else instead. I'd say that's systemd maintainers jobs to not backport risky patches, but I've also had a look at the git log and while I don't see anything suspicious in the 109 commits there it's impossible to say it won't break a thing. (mandatory xkcd here: https://xkcd.com/1172/ )
As I said, I've done the easy part :)
