From: "iTrooz" <iTrooz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Wed, 12 Oct 2022 19:05:44 +0000
Message-ID: <184488.c1276614738@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1276614738
X-GitHub-Login: iTrooz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be fantastic if ImHex supported looking for plugins under PREFIX/share/imhex (or similar) out of the box so that the the files installed through make install are available/usable.

Do you mean the `make install` of ImHex ? It installs plugins under `PREFIX/[lib|lib64]/imhex/plugins` by default for almost every package now [(see the release artifacts)](https://github.com/werWolv/imHex/releases/). Only the AppImage uses `PREFIX/share/imhex` (with IMHEX_PLUGINS_IN_SHARE) for some reason related to path hardcoding (I don't really remember)

> Basically if we can have an option to provide the path for the plugins (and the rest from ImHex-Patterns) at build-time, that would be great.

I personally think it is a bad idea to add another location for the plugins, because we would end up confusing people making plugins, and make overall packaging harder (I understand it's not my decision to make through). Is there a reason why this would help you, rather than using `PREFIX/[lib|lib64]/imhex/plugins` ?

EDIT : Relevant code : https://github.com/WerWolv/ImHex/blob/dd9b6643e6e535765f8b464c4c35d557bdd64e44/cmake/build_helpers.cmake#L100-L106
