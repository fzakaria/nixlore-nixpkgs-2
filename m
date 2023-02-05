From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: enable recommendedProxySettings
Date: Sun, 05 Feb 2023 22:40:31 +0000
Message-ID: <214826.c1418284691@nixpkgs.nixlore.dev>
In-Reply-To: <214826@nixpkgs.nixlore.dev>
References: <214826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214826#issuecomment-1418284691
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kind of wondering why other existing setups worked fine without (we know of at least ours, and probably a couple others).

Maybe you've enabled recommendedProxySettings globally (`services.nginx.recommendedProxySettings`)?

> did you get any errors?

Firefox kept getting 401 on its requests to `/1.5/4/info/collections`. It then took me a surprisingly large amount of time to coax the actual error from `syncserver-rs` (because it's normally built with any logging above the level of `info` not compiled in at all).
