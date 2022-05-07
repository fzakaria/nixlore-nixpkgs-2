From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sat, 07 May 2022 20:19:18 +0000
Message-ID: <171976.c1120282253@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120282253
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, true. The browser string in the Discord binary is Chrome/91.0.4472.164 Electron/13.6.6. Looking at the log, the magic commit https://github.com/harfbuzz/harfbuzz/commit/da7dba0002616eab73b7dd1621274992ce6eb2aa only rolled around [Jan 12 2022](https://chromium.googlesource.com/chromium/src/third_party/+/3c97613d1cf831daba0340599dada7c4bd1d7426%5E%21/), which judging from the [version history](https://en.wikipedia.org/wiki/Google_Chrome_version_history) would correspond to Chrome 97 or 98. The latest versions of Electron are 100+, which probably is sufficient, so the issue is as [ckiee](https://github.com/ckiee) says, that Discord hasn't updated to the latest Electron. Incidentally there is also a security bug fixed in electron 13.6.8: [link](https://support.discord.com/hc/en-us/community/posts/5220185294615-Which-electron-version-is-discord-currently-using-), and an [open Electron bug](https://github.com/electron/electron/issues/31129) about backporting Harfbuzz 3.0

Well, as far as fixes, it suffices to recommend installing another CJK font that isn't variable. We could also package the non-variable Noto CJK font for some amount of time so people can easily install it if they run into problems. Or maybe there is some patchelf magic that would let us replace the harfbuzz in the discord binary?
