From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Thu, 21 Mar 2024 08:42:15 +0000
Message-ID: <108154.c2011648206@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-2011648206
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning this here in case it may be useful to someone: I packaged up TabFS for firefox in my personal config: https://github.com/zeorin/dotfiles/commit/da6dc79e6295562e398a5584a1d579b0a3ce647f.
Two features I quite like:

- a `tabfs-sign-unlisted-extension` script that will upload TabFS to AMO for signing as an unlisted extension, bring your own AMO API credentials. Also, you'll have to come up with your own `addonId` and native messenger name. Since this requires secrets at build time, the intention is that you run this seperately to a nix build and commit the resulting signed xpi. This file is then used in my tabfs derivation to install into firefox (in my case I'm using Home Manager to do that).
- a wrapper that sets `TABFS_MOUNT_DIR`, so I can mount to different dirs for different FF profiles simultaneously.
