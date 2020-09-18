From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Fri, 18 Sep 2020 09:37:30 +0000
Message-ID: <98030.c694765789@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-694765789
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```pc
> prefix=@CMAKE_INSTALL_PREFIX@
> exec_prefix=${prefix}
> libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
> includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
> ```
You should notify upstream that they construct those paths in their pkg-config file improperly. You can link them to [jtojnar/cmake-snips](https://github.com/jtojnar/cmake-snips) for a better explanation, specifically the sections "**Assuming `CMAKE_INSTALL_<dir>` is relative path**" and "**Concatenating paths when building pkg-config files**".

If you can't wait until upstream fixes this though, then there are patches in Nixpkgs you could adapt to it in the meantime, see [pkgs/development/libraries/yder/fix-pkgconfig.patch](https://github.com/NixOS/nixpkgs/blob/601221807c7d78aaf7407824f20e0b9a52dec733/pkgs/development/libraries/yder/fix-pkgconfig.patch). They're *also* improper but should fix this specific problem for now, just make sure to add a comment linking it to the upstream issue so it can be removed once a proper fix is in place and it's time to update this package. :slightly_smiling_face:
