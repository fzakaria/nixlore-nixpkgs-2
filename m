From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: init at 3.31
Date: Sun, 17 Oct 2021 15:35:37 +0000
Message-ID: <141868.c945146135@nixpkgs.nixlore.dev>
In-Reply-To: <141868@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868#issuecomment-945146135
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what the general Nix practice is on packaging individual Wine applications, but I thought it was fitting in this case because judging by the aforementioned arch package, some config is needed to run Winbox.

I personally very much appreciate having Wine applications nicely integrated in my OS assuming they work without too many issues. That's certainly the case for Winbox as far as I can tell.

That said, there's an issue with this PR as-is: when launched wine seems to set `argv[0]` to the `.exe` name passed. Due to your symlink/wrapper approach the actual executable is a store path containing a nix hash. Because of this my WM (GNOME) fails to match running instances it to it's desktop entry - as a result the pretty icon you provided isn't used and the filename on hover is: `mhm7vw9b25cz8fy14c9vd6p6wglkdkgh-winbox64.exe`

I think the easiest fix is to copy the executable to `bin/winbox.exe` in the final derivation and create the wrapper as `bin/winbox`. Then set `StartupWMClass=winbox.exe` in the desktop entry as required.
