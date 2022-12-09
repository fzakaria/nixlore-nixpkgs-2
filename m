From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix build
Date: Fri, 09 Dec 2022 14:44:24 +0000
Message-ID: <205193.c1344392932@nixpkgs.nixlore.dev>
In-Reply-To: <205193@nixpkgs.nixlore.dev>
References: <205193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205193#issuecomment-1344392932
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing, it seems to work fine entirely without `extraPackages = [ systemd ]`. The AppImage does not seem to contain any files related to systemd or udev. Maybe they dropped the libsystemd dependency?

It's not unusual for libsystemd/udev to get loaded by way of dlopen when available (without crashing if it is unavailable, like `DT_NEEDED` would), especially by Chromium-based apps, but there don't seem to be any log messages related to it being missing.

I'm not familiar enough with AppImage, but my understanding was that they're supposed to be a fully self-contained rootfs, similar to a Docker image, so I assume that even on impure distros there is no system-supplied libsystemd injected into the app environment. Presumably we were injecting _ours_ solely to override a previously-present libsystemd that didn't play well with user namespaces.

Unless I'm misunderstanding something, I think we should just drop the `systemd` dependency entirely.
