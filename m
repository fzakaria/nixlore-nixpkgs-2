From: "rgoulter" <rgoulter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Sun, 02 Oct 2022 14:21:50 +0000
Message-ID: <101616.c1264655541@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-1264655541
X-GitHub-Login: rgoulter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is driving me bonkers. How can I make it stop? Avoid Gnome?

https://wiki.archlinux.org/title/GNOME/Keyring#Disable_keyring_daemon_components

This worked for me. (It's also mentioned in OP).

Of course, `gnome-keyring-ssh.desktop` isn't under `/etc` in NixOS; so you'll have to go to `/nix/store` and find with e.g. `find . -name gnome-keyring-ssh.desktop 2>/dev/null`.
