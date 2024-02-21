From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Wed, 21 Feb 2024 08:23:02 +0000
Message-ID: <189851.c1956116822@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1956116822
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone managing their own mime associations, make sure `share/applications/mimeinfo.cache` exists in whichever of the `XDG_DATA_DIRS` paths that xdg-desktop-portal would find its mime associations. it's easy to get by without this file, and only `mimeapps.list`, until you have a program which specifically wants to query _all_ handlers for a filetype (which the portal does) instead of just the default (which the `gio open` example does).

`update-desktop-database ~/.local/share/applications` (from `desktop-file-utils` package) can generate `mimeinfo.cache` when pointed to a directory of .desktop files.
