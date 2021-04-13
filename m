From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 21:41:47 +0000
Message-ID: <119306.c819072798@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-819072798
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we use /usr/lib/systemd? 

For the same reasons we don't randomly pick up libraries from a `/usr/lib` - these interdependencies should be explicit.

In fact, `/usr/lib/systemd` is `${systemd}/lib/systemd` in NixOS (mostly cause that's where systemd also adds its own files).

Randomly picking up things from stateful paths, that survive reboots easily gets hairy, especially if multiple things are managing that folder. We shouldn't do this, especially not by default.

`/run/systemd/system` (and the and the difficulties due to it being lost after reboot) is unrelated to this discussion.

There is https://github.com/NixOS/nixpkgs/pull/112891, which provides a simple attribute to explicitly add other paths to look for unit files, including in more persistent locations.

Dysnomia has moved to just set that option, and I just filed a PR to update the docs on extra-container: https://github.com/erikarvstedt/extra-container/pull/20

I wasn't aware extra-container did also piggy-back on the path that was patched in for Dysnomia (which was long broken in nixpkgs).

In addition to the PR for extra-containers, I added a release note entry, in case there's anything else using that path: https://github.com/NixOS/nixpkgs/pull/119368
