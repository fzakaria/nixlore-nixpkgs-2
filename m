From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 21:24:23 +0000
Message-ID: <201359.c1317686108@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1317686108
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we use --set-default instead of --set, this won't be an issue

<del>`--set-default` doesn't help because Wayland is used [if `MOZ_ENABLE_WAYLAND` exists at all](https://github.com/mozilla/gecko-dev/blob/8cfe1317c14fe6c997193141b8807d58f92c4f48/toolkit/xre/nsAppRunner.cpp#L4499). In other words, `MOZ_ENABLE_WAYLAND=1` and `MOZ_ENABLE_WAYLAND=0` (or anything else) [do the same thing](https://bugzilla.mozilla.org/show_bug.cgi?id=1588129).</del>

Edit: My bad, I read the code too quickly :facepalm: It does help now and `*waylandPref == '1'` is checked. My apologies.
