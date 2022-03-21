From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Mon, 21 Mar 2022 09:19:59 +0000
Message-ID: <161652.rc830891811@nixpkgs.nixlore.dev>
In-Reply-To: <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r830891811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpwquality/python-binding-prefix.patch b/pkgs/development/libraries/libpwquality/python-binding-prefix.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/python/Makefile.am
> ++++ b/python/Makefile.am
> +@@ -14,7 +14,7 @@ all-local:
> + 	CFLAGS="${CFLAGS} -fno-strict-aliasing" @PYTHONBINARY@ setup.py build --build-base py$(PYTHONREV)
> + 
> + install-exec-local:
> +-	CFLAGS="${CFLAGS} -fno-strict-aliasing" @PYTHONBINARY@ setup.py build --build-base py$(PYTHONREV) install --prefix=${DESTDIR}${prefix}
> ++	CFLAGS="${CFLAGS} -fno-strict-aliasing" @PYTHONBINARY@ setup.py build --build-base py$(PYTHONREV) install --prefix=${lib}

This looks reasonable way to change the output. Though I would keep the `DESTDIR` part, even though we do not use it, to make the diff minimal.
