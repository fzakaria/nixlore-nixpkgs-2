From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Tue, 18 Jan 2022 22:43:36 +0000
Message-ID: <151105.c1015900206@nixpkgs.nixlore.dev>
In-Reply-To: <151105@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#issuecomment-1015900206
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succeeds now. Looking at the [source code](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/41.2/js/gdm/loginDialog.js#L1071) this seems to be a timing issue: `loginItem` is null, probably because the `_timedLoginUserListHold` hold isn't being waited on, because the first task doesn't actually return the hold (this was changed in https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/11965324938bc99e1507682b6f9db1eeaef1eeeb#16ed50f668d0ddd1464a281f6a1ddcaf482d5bd8_1052_1055 8 months ago). I will PR upstream with a fix, in the meantime maybe we should increase the autologin delay to 2 or 3 seconds.

I'm confident that the issue isn't related to this PR, though it is related to https://github.com/NixOS/nixpkgs/pull/150980 since this is specific to timed logins.
