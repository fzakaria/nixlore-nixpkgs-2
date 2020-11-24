From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Tue, 24 Nov 2020 14:40:22 +0000
Message-ID: <98094.c733016395@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-733016395
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/pull/99382#issuecomment-702801091, I don't think we should try to play cat and mouse with upstream, at least until their refactoring is still ongoing.

There has been a some work ongoing recently in making our systemd expression somewhat more composable, and `systemd-minimal` isn't too bad anymore. We might be able to do some more yakshaving in other places to distinguish between libudev and libsystemd, but I'm not sure if this is worth the effort.

I propose closing this one, the current approach is somewhat safe, and much less annoying or confusing than it was while this issue was opened - and there's a clear distinction, as `systemdMinimal` as a different `name`, too.
