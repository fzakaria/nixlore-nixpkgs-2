From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 09:05:09 +0000
Message-ID: <256934.c1761173487@nixpkgs.nixlore.dev>
In-Reply-To: <256934@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#issuecomment-1761173487
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the directory in the `network.proxy.socks` about:config option is simply incremented each time

Could you clarify that? We're actually overwriting `network.proxy.socks` currently because of https://github.com/NixOS/nixpkgs/issues/219750 which was implemented in https://github.com/NixOS/nixpkgs/pull/226177.

I've just removed the `user_pref` setting that config from our package and it seems to work again.
Probably this was also covered by the "red screen of death" fixes in 13.0.
