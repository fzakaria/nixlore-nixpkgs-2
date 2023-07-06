From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: preserve meta attributes
Date: Thu, 06 Jul 2023 09:09:54 +0000
Message-ID: <239658.c1623277244@nixpkgs.nixlore.dev>
In-Reply-To: <239658@nixpkgs.nixlore.dev>
References: <239658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239658#issuecomment-1623277244
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rtl8723bs-firmware` and `rtl8761b-firmware` are colliding with `linux-firmware`. It seems that before this change they were winning over `linux-firmware` (not sure why) but after `linux-firmware` is, because it has a higher priority (see e4610f2965c2).
This is actually the original behavior before 8aa8e0ce introduced firmware compression.

I'm don't know the motivation for giving `linux-firmware` higher priority, I would expect to opposite, actually: give it a lower priority so users can override it with more specific firmwares.

pinging @edolstra
