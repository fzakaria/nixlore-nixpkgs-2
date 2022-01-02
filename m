From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: remove qt for x86_64-darwin due to build issues with qt
Date: Sun, 02 Jan 2022 00:37:38 +0000
Message-ID: <153113.c1003642380@nixpkgs.nixlore.dev>
In-Reply-To: <153113@nixpkgs.nixlore.dev>
References: <153113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153113#issuecomment-1003642380
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an LLVM bump regression:
```
In file included from pinentrydialog.cpp:30:
In file included from ./pinentrydialog.h:29:
In file included from /nix/store/yywbwgbd1k3ld4lxwqhb3ib121zwyhxf-qtbase-5.12.10-dev/include/QtWidgets/QDialog:1:
In file included from /nix/store/yywbwgbd1k3ld4lxwqhb3ib121zwyhxf-qtbase-5.12.10-dev/include/QtWidgets/qdialog.h:43:
In file included from /nix/store/yywbwgbd1k3ld4lxwqhb3ib121zwyhxf-qtbase-5.12.10-dev/include/QtWidgets/qtwidgetsglobal.h:43:
In file included from /nix/store/yywbwgbd1k3ld4lxwqhb3ib121zwyhxf-qtbase-5.12.10-dev/include/QtGui/qtguiglobal.h:43:
In file included from /nix/store/yywbwgbd1k3ld4lxwqhb3ib121zwyhxf-qtbase-5.12.10-dev/include/QtCore/qglobal.h:45:
In file included from /nix/store/bb0bgspj580fghgzv9d9zvk5k9nn98d3-libcxx-11.1.0-dev/include/c++/v1/type_traits:417:
In file included from /nix/store/bb0bgspj580fghgzv9d9zvk5k9nn98d3-libcxx-11.1.0-dev/include/c++/v1/cstddef:37:
../version:1:1: error: expected unqualified-id
1.2.0-unknown
^
```
I've seen a similar issue https://github.com/pysathq/pysat/pull/102 where `#include <version>` from inside libc++ is somehow picking up a header file from a build directory. Could be that some wrong `-isystem` is creeping into the build, but that would be a bug in our cc-wrapper.

cc @toonn
