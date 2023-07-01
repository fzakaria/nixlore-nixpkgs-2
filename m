From: "rollcat" <rollcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtklock package does not set up PAM config, making it impossible to unlock the screen
Date: Sat, 01 Jul 2023 10:34:28 +0000
Message-ID: <240886.c1615839465@nixpkgs.nixlore.dev>
In-Reply-To: <240886@nixpkgs.nixlore.dev>
References: <240886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240886#issuecomment-1615839465
X-GitHub-Login: rollcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The workaround is mentioned in the package's longDescription field -
> [...]
> I am not sure what would be a better solution?

You're correct! I totally overlooked that. I usually go looking for `programs.*.enable`, which I think would be the most user-friendly way to install the package and have a minimal working setup.

Having `programs.gtklock.plugins = []` would also be a nice way to enable extra plugins, or specify other configuration (the program is already searching `$XDG_CONFIG_DIRS`).
