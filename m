From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 12:52:12 +0000
Message-ID: <189851.c1238109203@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238109203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share the whole contents of `~/.local/share/flatpak/exports/share/applications/org.mozilla.firefox.desktop`? Maybe it is broken (https://github.com/NixOS/nixpkgs/issues/156664 comes to mind).

Does `gio open https://jbdpbthere` run from your session work?

It is weird that `gio mime` returns no registered applications. I would expect that to only happen when there are no valid desktop files. But then why the difference? The enly explanation that comes to mind is that the desktop file’s `Exec` key could depend on `PATH`, which is different.
