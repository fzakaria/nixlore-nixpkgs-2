From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 17:10:44 +0000
Message-ID: <96697.c685007379@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-685007379
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are ignoring FontPath because their goal is to not need a configuration file

So it's not reading /etc/X11/xorg.conf at all?

> This parameter would be passed to the xwayland derivation as an argument with a default value of empty string.

Works but would still happen by overriding the package using an overlay.  Being a configure flag it would force a rebuild every time. We could use `/run/current-system/sw/share/X11/fonts` to reduce the number of rebuilds to only one, though it won't be deterministic.
