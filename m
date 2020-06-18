From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgpg-error fails to cross-compile
Date: Thu, 18 Jun 2020 13:29:20 +0000
Message-ID: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere between the current `nixpkgs-unstable` channel and `master` `libgpg-error` cross-compilation broke.

It's a dependency of gpg, and systemd is usually compiled with a minimal gpg, to verify container image signatures - meaning this currently breaks NixOS cross. It's probably in the dependency closure of a lot of other stuff, so fixing it is probably better than building a systemd without a minimal gpg ;-)

https://github.com/NixOS/nixpkgs/pull/89219 seems unrelated - while it looks like this might have [improve things](https://github.com/gpg/libgpg-error/blob/libgpg-error-1.38/NEWS#L13), it was targeted to `staging`, is currently in [`staging-next`](https://github.com/NixOS/nixpkgs/pull/90447), but not yet in master - so it broke before that, and still fails with it.

I'm currently bisecting this, but wanted to open a tracking issue, in case anyone else is running into this.

cc @NixOS/exotic-platform-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91016
