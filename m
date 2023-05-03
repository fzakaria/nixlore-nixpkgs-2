From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Wed, 03 May 2023 00:33:54 +0000
Message-ID: <227795.c1532313922@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1532313922
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao maybe we can revive something like #174306 or just straight up patch Qt to also search in a dir like `/etc/qt` for conf files?

I've looked through a lot of qtbase code and I really don't see a clever way out of this without patching Qt because they make a lot of assumptions that we break (even after their work to make Qt "relocatable" in 5.14)

Also it seems this may prevent loading Qt6 QML apps, rather than just being a cosmetic problem as I initially assumed
