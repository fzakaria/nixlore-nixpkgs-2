From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Terminal unable to open custom URI scheme links
Date: Sat, 09 Apr 2022 10:25:57 +0000
Message-ID: <167976.c1093870340@nixpkgs.nixlore.dev>
In-Reply-To: <167976@nixpkgs.nixlore.dev>
References: <167976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167976#issuecomment-1093870340
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the issue just was that the desktop file expected the script to be found on `PATH` but since it was in `~/.local/bin`, which is added to `PATH` by my fish config, so it might not have been passed to the gnome-terminal-server systemd service.

I tested it even after switching the `Exec` line to an absolute path and it was still broken but maybe it was just some cache.
