From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 11:15:11 +0000
Message-ID: <96697.c684776713@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-684776713
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as I said, Xwayland doesn't handle compressed font files (at least when FontPath is specified via `xset`), the font is listed in a `XListFonts` call, but if you try to open the font, you'd get a null pointer.
The second issue I had is: I coundn't find a way to configure a FontPath in Xwayland, it seems like it doesn't consider `xorg.conf` FontPaths.
Probably they are not issues to fix in this PR, but I thought it was interesting to know.
