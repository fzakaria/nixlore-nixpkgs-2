From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_libsolve_cannot_be_found_by_CMake=E2=80=99s_find=5Fpackage?=
Date: Mon, 04 Jan 2021 03:08:51 +0000
Message-ID: <107430.c753733637@nixpkgs.nixlore.dev>
In-Reply-To: <107430@nixpkgs.nixlore.dev>
References: <107430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107430#issuecomment-753733637
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibSolv provides a find module instead of a config file, which is specified using CMAKE_MODULE_PATH rather than CMAKE_PREFIX_PATH. While this happens to work with FHS distros (because the module ends up alongside the internal cmake modules), it's definitely atypical and not recommended. It's preferable for packages to use more modern config file packages.

Pending an upstream fix, we should probably just specify `-DCMAKE_MODULE_PATH=${libsolv}/share/cmake/Modules`

https://github.com/openSUSE/libsolv/issues/56
https://stackoverflow.com/questions/10765885/how-to-install-your-custom-cmake-find-module/10766438#10766438
