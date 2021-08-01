From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Sun, 01 Aug 2021 08:50:29 +0000
Message-ID: <132087.c890478617@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-890478617
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I'm sure that a proper startup sequence _can_ be engineered, we just have to keep in mind the readability and maintainability of the code, as well as making sure that any solution doesn't cause more problems than it fixes.

FWIW I've had similar experiences with trying to encode complex file-based dependencies into systemd in the past.  It always seems like it should be possible, but actually writing the dependencies ends up being very fiddly because the systemd language sometimes requires you to write similar sounding things multiple times to get the desired effect.  It's then a pain to test that you actually got the dependencies right because you have to repeatedly restart things and hope it wasn't just timing that made it work.  And, once you've done that, the resulting services behave counter-intuitively sometimes (e.g. if you stop a service with a path dependency, and then change the file at the path, then systemd will try to start the service back up).

On the other hand, "it tries to restart every 5s forever" is trivial to explain and reason about, even if feels a bit hacky.
