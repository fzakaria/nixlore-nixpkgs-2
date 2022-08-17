From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: add lxml dependency
Date: Wed, 17 Aug 2022 14:40:56 +0000
Message-ID: <186868.c1218103887@nixpkgs.nixlore.dev>
In-Reply-To: <186868@nixpkgs.nixlore.dev>
References: <186868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186868#issuecomment-1218103887
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no upstream issue, probably because few people actually run `mp_tile.py` directly. Normally it is imported as a library, which unfortunately doesn't work either because of the shell script wrapper. This latter issue is not specific to mavproxy, see: https://github.com/NixOS/nixpkgs/issues/72345

IMO neither of these issues should block a routine update. I created a PR to fix the default tile service (https://github.com/ArduPilot/MAVProxy/pull/1100), but I don't we need to backport it, especially given the frequency of mavproxy releases.
