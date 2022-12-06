From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Tue, 06 Dec 2022 23:52:41 +0000
Message-ID: <201951.c1340170803@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1340170803
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, this seems fine to me. Minor nits:

* The `variants` parameter for `noto-fonts-lgc-plus` seems strange to me because if you do override it it's going to be a meaningfully different package with the same name; probably just exposing mkNoto is good enough?
* Given that the abbreviated name is somewhat obscure, it'd be good to override `meta.description` with an explanation of what it contains.
* Perhaps instead of an option in the KDE to override the Noto package, just have an option to disable adding fonts entirely? Then you can add whatever UI and monospace font you want to `fonts.fonts` yourself. Unless Plasma has a hard dependency on Noto Sans and Hack?
