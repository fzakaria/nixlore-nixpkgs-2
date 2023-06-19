From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.21.1 -> 0.22
Date: Mon, 19 Jun 2023 06:22:25 +0000
Message-ID: <238522.c1596580304@nixpkgs.nixlore.dev>
In-Reply-To: <238522@nixpkgs.nixlore.dev>
References: <238522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238522#issuecomment-1596580304
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks xgcc:
```
make[4]: Entering directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/po'
msgfmt -o de.mo ../../../../gcc-12.3.0/libstdc++-v3/po/de.po
msgfmt -o fr.mo ../../../../gcc-12.3.0/libstdc++-v3/po/fr.po
msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
make[4]: *** [Makefile:564: de.mo] Error 1
```

Does anyone have an idea? The build of gettext finds libiconv…
