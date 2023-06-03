From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sat, 03 Jun 2023 19:51:56 +0000
Message-ID: <222536.c1575161400@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1575161400
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the PR is pretty much good to go: it's a vast improvement over the original module, which honestly was kind of a toy. I would recommend two things:

- Try to make the resulting hostapd.conf more human-readable: it sometimes happen that you need to inspect it and it's kind of a mess of blank lines, right now. You can look at 33372e8b75 (wpa_supplicant) for inspiration. In this case indentation is not required, so it's a bit easier to do.

-  Add `mkChangedOptionModule` for the removed options: a blind `nixos-rebuild` should at least warn that a breaking change took place and point to the release notes or (better) offer migration instructions.

Also the relase notes need to be moved to 23.11, 23.05 is already out.
