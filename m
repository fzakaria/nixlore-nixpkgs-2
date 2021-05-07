From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Fri, 07 May 2021 09:57:34 +0000
Message-ID: <121934.rc628083242@nixpkgs.nixlore.dev>
In-Reply-To: <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r628083242
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +    qmake
> +  ];
> +
> +  preConfigure = ''
> +    perl ${qtbase.dev}/bin/syncqt.pl -version ${lib.getVersion qtbase}

Qmake can run this automatically if you `leaveDotGit = true` in `src` (I think) or manually set `CONFIG+=git_build` in `qmakeFlags`, but it's currently broken (#76080). #118904 is supposed to fix that.

The `-version` value is then taken from the `.qmake.conf` file in the root of `src`, which is `MODULE_VERSION = 0.0.0`. I don't think this version reflects the Qt version it was built against, but the module's version for API compatibility? [Debian patches this to `5.0.0`](https://salsa.debian.org/qt-kde-team/qt/qtfeedback/-/blob/master/debian/patches/1001_revert_module_version.patch), [Alpine leaves it as `0.0.0`](https://pkgs.alpinelinux.org/contents?branch=edge&name=qt5-qtfeedback&arch=aarch64&repo=community). :man_shrugging:
