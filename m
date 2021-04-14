From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 12:38:02 +0000
Message-ID: <119376.c819485141@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819485141
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda What happens there is that qutebrowser needs to know the exact QtWebEngine version for various things it does (darkmode arguments, workarounds for QtWebEngine/Chromium bugs, etc.). Unfortunately, there's no version getter in QtWebEngine, so it needs to resort to other means of finding out. When QtWebEngine is fully initialized it can parse the version from the user agent it gets from QtWebEngine, but for most workarounds, we need to know the version before that's possible.

What's happened there is that qutebrowser's guessing ended up being wrong, compared to the version extracted from the user agent later. I'll improve that specific situation (~~there'll be no QtWebEngine 5.15.4, so qutebrowser should guess QtWebEngine 5.15.3 with PyQtWebEngine >= 5.15.4 but < 6~~). Edit: Actually there will probably be a 5.15.4 release of QtWebEngine, just like there was with 5.15.3, and there might not be a corresponding PyQtWebEngine release, so all bets are off really...

However, it actually shows a deeper issue (which also explains why it works on Arch): The most reliable way for qutebrowser to get that information is to parse it from the `libQt5WebEngineCore.so` file (using a regex, I wish I was kidding, but alas, it's the only thing that works other than guessing).

I'd expect that parsing to work on NixOS, but the "(from PyQt)" indicates that it failed. Could you launch with `--debug` and show the full logs up to that warning?
