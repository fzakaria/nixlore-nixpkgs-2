From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Sun, 19 Jul 2020 02:34:32 +0000
Message-ID: <93454.c660575292@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-660575292
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the change that happened in June was https://github.com/NixOS/nixpkgs/pull/90386 which is intended to address this issue https://github.com/NixOS/nixpkgs/issues/86422

NixOS will now automatically update `systemd-boot`, but only does so if it detects that systemd-boot has previously been installed, and is currently an older version.  It looks like you have `gummiboot` in your `/boot`, which is a quite old version (before it was renamed to `systemd-boot`).  Unfortunately the name change means that `bootctl status` doesn't detect the fact that you have `gummiboot`/`systemd-boot` installed.  In it's current state, you just aren't getting the `systemd-boot` updates properly, but it shouldn't cause any other issues.

You should be able to just run `bootctl install` once to force reinstallation of systemd-boot.
