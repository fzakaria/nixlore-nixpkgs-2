From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 113: swaylock-1.5: 1 advisory [9.1]
Date: Thu, 14 Apr 2022 20:45:03 +0000
Message-ID: <168688.c1099605815@nixpkgs.nixlore.dev>
In-Reply-To: <168688@nixpkgs.nixlore.dev>
References: <168688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168688#issuecomment-1099605815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOL, who requested a CVE for this?!? (I doubt that upstream approves of it :D)

> swaylock before 1.6 allows attackers to trigger a crash and achieve unlocked access to a Wayland compositor.

This was always known and applies to most screenlockers... (works as intended - and there were always hacks like `swaylock || pkill ...`).

https://github.com/swaywm/swaylock/pull/219 is definitely super nice and I was very excited when I first heard about it. However, that PR implements a new security feature that makes swaylock more secure and it's not like older swaylock versions became more insecure via a new attack...

Additionally https://github.com/swaywm/swaylock/pull/219 requires support from the Wayland compositor and, e.g., Sway doesn't support it yet (https://github.com/swaywm/sway/pull/6879 - and even the River PR used for testing isn't merged yet: https://github.com/riverwm/river/pull/497). Some Wayland compositor might already implement it (although I'm not aware of one) but definitely not a Wayland compositor in NixOS 21.11.

So I'll go ahead and simply close this issue as the CVE isn't relevant, especially not for NixOS 21.11.
(If someone wants to backport swaylock 1.6 that's fine with me but at least https://github.com/swaywm/swaylock/pull/219 doesn't help yet.)
