From: "Frenzie" <Frenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Fri, 24 Jun 2022 17:23:13 +0000
Message-ID: <178557.c1165779962@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1165779962
X-GitHub-Login: Frenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason we "vendor" e.g. zstd is because the primary target is embedded systems.

It should be perfectly fine to use djvulibre, freetype2, fribidi, giflib, glib (or perhaps rather sdcv; that's just a dependency), harfbuzz, libffi, libiconv, libjpeg-turbo, libpng, libunibreak, possibly luajit (if sufficiently recent), luasec/luasocket (if sufficiently recent), minizip, **NOT MuPDF**, sdcv, sqlite, zlib, and zstd from the system, probably a few more. NB The *zmq stuff is mesozoic era and incompatible with recent versions.

But yes, if you run the tests you should get a reasonably decent indication.

Doing so would require some time investment in koreader-base. For example by introducing some kind of `MINIMAL_DESKTOP` variable to say that we're in some kind of Debubuntu/NixOS environment where we want to use the system libraries if available.
