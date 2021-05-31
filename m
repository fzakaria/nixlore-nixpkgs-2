From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxml2.dev: cmake module doesn't have a correct LIBXML2_LIBRARY_DIR
Date: Mon, 31 May 2021 00:46:28 +0000
Message-ID: <125008.c851097627@nixpkgs.nixlore.dev>
In-Reply-To: <125008@nixpkgs.nixlore.dev>
References: <125008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125008#issuecomment-851097627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are new CMake files https://gitlab.gnome.org/GNOME/libxml2/-/commit/2a2c38f3a35f415e7f407e171c07bb48bda0711e, which probably override the package definitions shipped with CMake itself.

Unfortunately, they are hand-written and do not support multiple outputs. I would try either removing `$dev/lib/cmake/libxml2/libxml2-config.cmake` or patching https://gitlab.gnome.org/GNOME/libxml2/-/blob/13ad8736d294536da4cbcd70a96b0a2fbf47070c/libxml2-config.cmake.in#L33-35 to use `@CMAKE_INSTALL_FULL_INCLUDEDIR@` and `@CMAKE_INSTALL_FULL_LIBDIR@` for now.

In the future, it might be nice to port libxml2 to CMake’s native config generators.
