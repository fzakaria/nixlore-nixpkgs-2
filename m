From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: unset GDK_BACKEND with forceWayland
Date: Sun, 30 May 2021 11:57:02 +0000
Message-ID: <119804.c850988092@nixpkgs.nixlore.dev>
In-Reply-To: <119804@nixpkgs.nixlore.dev>
References: <119804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119804#issuecomment-850988092
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using sway.
My environment does not contain the `GDK_BACKEND` env variable, and `xdg-open http://google.com` opens the link in firefox just fine. However, opening any link from slack causes it to call `xdg-open` with this environment variable set to `x11`, which causes the firefox IPC to fail (since it's trying to go via x11).

I've checked the slack wrapper, and it does not set GDK_BACKEND, so I have no idea where it's coming from. IRC suggested using the firefox-wayland wrapper to force firefox to use wayland, but it turned out not to have this 'feature'.
