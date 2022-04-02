From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 20:21:25 +0000
Message-ID: <166879.c1086716169@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086716169
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edit: I think the person who started this discourse thread is the same person who committed the bugfix that was released in libtool-2.4.7)

> I was talking to @alyssais about this. She pointed out https://discourse.nixos.org/t/rfc-libtool-updates-and-improved-nix-nixos-support/15660 this to me too, which is very exciting.

Yes, that's certainly good news!  But just like the bugfix in libtool-2.4.7, it won't affect the hundreds (or thousands?) of packages that have an old `libtool.m4` vendored into their `./configure`.  This brings us to your other point:

> I would like to move closer to `autoreconfPhase` by default, for all platforms.

I would like that as well, but the amount of breakage it will cause is mind-boggling.  So many packages fail to build when you add `autoreconfHook`, it's depressing -- unless there is some secret magic trick I'm unaware of.

Making `autoreconfPhase` a requirement for newly-added packages is probably a good idea.

I hope this PR does not end up blocked on some hoped-for future `autoreconfPhase`-by-default.  This PR is the one and only thing preventing Hydra from building a mips64el bootstrap-files whose hash can be committed to `pkgs/stdenv/linux/bootstrap-files/`  ([proof](https://github.com/NixOS/nixpkgs/pull/166722#issuecomment-1085244318) from ofborg).  Making that wait for all the `autoreconfHook` bugs in all of nixpkgs to get fixed would be pretty soul-crushing.  I don't mind waiting until after the 22.05 release though; that is clearly more urgent right now.
