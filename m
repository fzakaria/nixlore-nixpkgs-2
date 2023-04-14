From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Fri, 14 Apr 2023 01:43:53 +0000
Message-ID: <223271.rc1166190212@nixpkgs.nixlore.dev>
In-Reply-To: <223271@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1166190212
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-find-tools-in-QTTOOLSPATH.patch b/pkgs/development/libraries/qt-6/patches/qtbase-find-tools-in-QTTOOLSPATH.patch
> @@ -0,0 +1,46 @@
> [...]
> +-    set(qdoc_bin "${doc_tools_bin}/qdoc${CMAKE_EXECUTABLE_SUFFIX}")
> +-    set(qtattributionsscanner_bin "${doc_tools_libexec}/qtattributionsscanner${CMAKE_EXECUTABLE_SUFFIX}")
> +-    set(qhelpgenerator_bin "${doc_tools_libexec}/qhelpgenerator${CMAKE_EXECUTABLE_SUFFIX}")
> ++    set(tool_dependencies_enabled FALSE)
> ++
> ++    find_path(qdoc_path name qdoc PATHS ENV QTTOOLSPATH)
> ++    find_path(qtattributionsscanner_path name qtattributionsscanner PATHS ENV QTTOOLSPATH)
> ++    find_path(qhelpgenerator_path name qhelpgenerator PATHS ENV QTTOOLSPATH)

We should use `find_program`  and then use `HOST` REGISTRY_VIEW ，query the registry matching the architecture of the host
