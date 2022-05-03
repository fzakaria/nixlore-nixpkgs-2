From: "lhindir" <lhindir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts: switch to variable fonts
Date: Tue, 03 May 2022 09:22:07 +0000
Message-ID: <166953.c1115895399@nixpkgs.nixlore.dev>
In-Reply-To: <166953@nixpkgs.nixlore.dev>
References: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953#issuecomment-1115895399
X-GitHub-Login: lhindir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only tangentially related, but since you're probably fairly familiar with the Noto packaging process now, I was wondering if you saw the [new version](https://developers.googleblog.com/2022/04/what-is-black-and-white-and-read-all.html) of the monochrome Noto Emoji (as opposed to Noto Color Emoji).

I can't seem to find the source on GitHub (the [noto-emoji repo](https://github.com/googlefonts/noto-emoji) still contains the old Noto Emoji, which is unmaintained and [pending removal](https://github.com/googlefonts/noto-emoji/pull/388)), but the new version is available from https://fonts.google.com/noto/specimen/Noto+Emoji/about under the SIL OFL. This bundle contains ttf's for five weights as well as a variable font; unfortunately, `fc-query` on the variable font indicates it only exposes three of these weights, so it might be best to hold off on the variable version for now.

What do you think about modifying the `noto-fonts-emoji` package to install this new version instead of the old one? The five weights weigh in under 5 MiB.
