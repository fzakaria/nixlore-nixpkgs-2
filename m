From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweaks: "Suspend when lid closed" option leaks store path in home directory
Date: Tue, 17 May 2022 21:37:42 +0000
Message-ID: <140336.c1129340570@nixpkgs.nixlore.dev>
In-Reply-To: <140336@nixpkgs.nixlore.dev>
References: <140336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140336#issuecomment-1129340570
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It finally happened for me; that store path got GC'd. The result is nothing unexpected but I thought I'd write it down: Gnome quietly starts suspending on lid switch again (no error message except presumably in the system log). It can be fixed by toggling the setting once (to remove the .desktop file) and back again (to recreate a fresh one with a working store path).
