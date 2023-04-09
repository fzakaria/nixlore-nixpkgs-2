From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.timezone fails on master: static timezone can be interactively changed when it shouldn't
Date: Sun, 09 Apr 2023 11:07:38 +0000
Message-ID: <224080.c1501103137@nixpkgs.nixlore.dev>
In-Reply-To: <224080@nixpkgs.nixlore.dev>
References: <224080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224080#issuecomment-1501103137
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked our old patch again: https://github.com/NixOS/nixpkgs/pull/216826/files#diff-0318a6cd550cf991c6c8b82ead9134f45dadc8b9e8532a724768695ab4789739L79

In NixOS, `/etc` is NOT read-only, and most things in `/etc` are symlinks to `/etc/static`, which is a symlink into the nix store - so the upstream systemd "/etc is read-only" detection doesn't work.

We have some corner cases where we do allow some of these things to be mutable:

 - We [start `systemd-timedated.service` with `NIXOS_STATIC_TIMEZONE=1` env var in case `config.time.timeZone` is set](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/locale.nix#L83), and in case `NIXOS_STATIC_TIMEZONE` is set, we previously disallowed configuring the time via `timedatectl`.
 - We don't create the `/etc/hostname` symlink if `networking.hostName` is set to `null`, so it can be changed by systemd, NetworkManager and other things. We wrongly (?) still disallowed the user to set it via `method_set_static_hostname`.

---

We previously disallowed setting machine info, locale, vc/x11 keyboard, `timedatectl set-local-rtc` and `timedatectl set-ntp`, which is probably fine (but definitely should be documented better in the patch message).

Some of this patch might even not need to be patched in, but we should check if upstream fails with a useful-enough error message (#80038).

---

@gdamjan happy to take a look at this next week.
