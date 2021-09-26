From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sun, 26 Sep 2021 11:02:06 +0000
Message-ID: <134618.c927284959@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927284959
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt Thank you. I applied some of the changes which I consider to be an improvement, others are pretty subjective.

- 2ca16d39: I'm more familiar with the inverted syntax and it makes sense to me, given umask applies a "mask".
- 793935cb: Not sure what is gained by not putting awk in the path, at least the `preStart` script is cleaner without a long store path in it.
- 99148c43: I prefer the current style, it's also used in 58 other NixOS tests (`grep -zrlP '\w =\n +\'\'' nixos/tests/ | wc -l`).
