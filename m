From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Tue, 20 Jul 2021 22:31:31 +0000
Message-ID: <102044.c883748976@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-883748976
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm I'm also running into this (in my case it's causing pkgs.octaveFull binaries not to be wrapped for Qt).

~~I don't use darwin often, but I can confirm this issue wasn't present in a previous build I did from nixpkgs master from 25 Aug 2020 which already contains the `patchelf --print-interpreter` change, so I think it's more likely patchelf was removed later somehow on darwin.~~

I take the above back, in this build octave did its own wrapping rather than using wrapQtAppsHook.  It looks like it was broken at that point too.
