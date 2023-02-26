From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop?: .telegram-desktop-wrapped crashes because of QT_QPA_PLATFORM=wayland, but normal telegram-desktop starts up fine
Date: Sun, 26 Feb 2023 14:28:08 +0000
Message-ID: <218370.c1445375223@nixpkgs.nixlore.dev>
In-Reply-To: <218370@nixpkgs.nixlore.dev>
References: <218370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218370#issuecomment-1445375223
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `~/.local/share/applications`, and try removing `userapp-Telegram Desktop-*.desktop`.
My theory is that telegram itself generates these broken (qt plugins search paths are set in the wrapper, without it they indeed could not be found) desktop entries, and is later used by browsers to launch telegram, causing the issue you are seeing now.
