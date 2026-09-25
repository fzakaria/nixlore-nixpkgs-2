From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Fri, 25 Sep 2026 11:54:31 +0000
Message-ID: <126590.c5831944542@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-5831944542
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Malix-Labs! It works quite well as a module, but I'm not confident any of it is a good fit for upstream.

It moves dependencies outside of a program's wrapper into the profile, which lets programs see files from other programs' dependencies. This has some implications. One, programs can't find their dependencies outside a profile. Two, it is, arguably, in conflict with nixpkgs preferring to keep runtime dependencies pure and explicit (see below).

Its `exclude` option keeps dependencies' services, menu entries, and completions from registering system-wide, but it needs maintaining by hand. And for programs like plasmashell, it has to copy the executable instead of linking it because KWin checks that the executable's path matches the program's desktop entry.

Though, nixpkgs has tried something like this before. From 2017 to 2019, it dropped the Qt and KDE wrappers and propagated their runtime dependencies into the profile (#26336). `wrapQtAppsHook` brought the wrappers back so programs find their plugins even outside a profile (#54525).
