From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sun, 03 Jul 2022 01:20:28 +0000
Message-ID: <179962.rc912416882@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r912416882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch b/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch
> @@ -0,0 +1,17 @@
> [...]
> +-	echo "#define PKGINCLUDEDIR \"$(pkgincludedir)\"" >>$@
> +-	echo "#define INCLUDEDIRSERVER \"$(includedir_server)\"" >>$@
> ++	echo "#define INCLUDEDIR \"/dev/null/include\"" >>$@
> ++	echo "#define PKGINCLUDEDIR \"/dev/null/include\"" >>$@
> ++	echo "#define INCLUDEDIRSERVER \"/dev/null/include/server\"" >>$@
> + 	echo "#define LIBDIR \"$(libdir)\"" >>$@
> + 	echo "#define PKGLIBDIR \"$(pkglibdir)\"" >>$@
> + 	echo "#define LOCALEDIR \"$(localedir)\"" >>$@

We could shave 16M more by removing `man` and `doc` output references.
