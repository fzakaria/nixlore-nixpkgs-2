From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: fix screenshot key and screen not locking when idle
Date: Sat, 27 May 2023 15:57:22 +0000
Message-ID: <233920.c1565546522@nixpkgs.nixlore.dev>
In-Reply-To: <233920@nixpkgs.nixlore.dev>
References: <233920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233920#issuecomment-1565546522
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM :upside_down_face:

@ofborg test gnome-flashback

I applied this PR to dd3626c0365eab4280a076a638ce45c9ee1c9e99 and things became very reasonable to me, at that time there are only two bash scripts in `libexec` named `gnome-flashback-{compiz,metacity}` and both calls `gnome-session`. Since #53695 wants to support custom sessions, things are re-implemented in `writeShellScriptBin` and nothing in `libexec` are useful anymore.

I believe in this case there are no reasons to drop `gnome-flashback-{clipboard,idle-monitor,media-keys}`. I am using this PR and I can (at least) confirm the screenshot key issue is fixed. The only things is that we are re-adding `libexec/gnome-flashback-metacity`, with a quick look I don't aware of anything that will try exec that so we should be safe.

> There's one more warning in the log about gnome-flashback-nm-applet failing to start

Looks like it looks for `nm-applet` (in `networkmanagerapplet`), but sounds like some people [don't like adding that](https://github.com/NixOS/nixpkgs/blob/23.11-pre/nixos/modules/services/x11/desktop-managers/xfce.nix#L108) to desktop modules :confused:
