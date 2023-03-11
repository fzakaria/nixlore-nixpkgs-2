From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Fix invalid desktop files
Date: Sat, 11 Mar 2023 20:41:05 +0000
Message-ID: <220694.c1465012281@nixpkgs.nixlore.dev>
In-Reply-To: <220694@nixpkgs.nixlore.dev>
References: <220694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220694#issuecomment-1465012281
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish, thanks for the fix!

> @doronbehar this should have been moved to the wrapper instead of removed, right?

I'm not sure the wrapper is the right place for this change, as the wrapper currently uses symlinks, and to change these lines in the `.desktop` files you'd have to be a bit more sophisticated in the wrapper and copy the files instead of symlinking.

In general we can rethink how much we want to do in the wrapper and how much in the unwrapped `postInstall`. I think that changes such as this and the rest that is done in the current `postInstall` we can all agree that no matter how you wrap your libreoffice, you will want these fixups to upstream's default `installPhase`. Hence I approve this PR.

Sorry for missing this `substituteInPlace` loop, I think I got the impression that it's not needed anymore, not sure why..
