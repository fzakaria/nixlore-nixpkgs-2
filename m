From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyudev: depend on udev instead of systemd
Date: Thu, 24 Mar 2022 08:55:21 +0000
Message-ID: <161012.c1077385883@nixpkgs.nixlore.dev>
In-Reply-To: <161012@nixpkgs.nixlore.dev>
References: <161012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161012#issuecomment-1077385883
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct.  I will revise this.

The big issue here is that libinput is bundled with a few python utilities for trackpad calibration, which use pyudev.  Almost everything depends on libinput-lib (but not these trackpad calibration utilities), so almost everything ends up dragging in systemd via libinput.

I am marking this as a draft in order to change the dependency from `systemd` to `udev`.  If that doesn't work I'll close this PR and open a different one to make the trackpad calibration utilities optional.
