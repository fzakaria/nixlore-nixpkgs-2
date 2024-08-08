From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Thu, 08 Aug 2024 21:38:34 +0000
Message-ID: <144170.c2276695357@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2276695357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion this is a bug in Nix.

You are mistaken.

> The table in the documentation clearly shows the CMAKE_INSTALL_XXXDIR variables are supposed to be relative paths:

The table just lists the defaults.

> The `GNUInstallDirs` documentation confirms this: [cmake.org/cmake/help/latest/module/GNUInstallDirs.html#module:GNUInstallDirs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html#module:GNUInstallDirs):

The next paragraph to the one you highlighted explicitly says absolute paths are allowed.

> The PR that referred this issue (https://github.com/capstone-engine/capstone/pull/2134) actually broke the fundamental assumption that CMake install prefixes are relocatable (at least they are supposed to be).

There is nothing fundamental about that assumption. Sometimes relocatability is just is not possible. For example, the pkg-config file will always have an absolute prefix hardcoded.

However, you are right that using `CMAKE_INSTALL_FULL_<dir>` form is suboptimal. The proper form for pkg-config is joining the non-`_full_` variable to `${prefix}` literal string as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files

But upstream projects often do not care about relocatability so they opt for a simpler build script using `_full_`. Though in the PR you linked, it does not look like the proper solution was discussed.
