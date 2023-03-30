From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Thu, 30 Mar 2023 13:09:44 +0000
Message-ID: <223271.rc1153241513@nixpkgs.nixlore.dev>
In-Reply-To: <223271.r1365082045@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.r1365082045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1153241513
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-find-tools-in-PATH.patch b/pkgs/development/libraries/qt-6/patches/qtbase-find-tools-in-PATH.patch
> @@ -0,0 +1,37 @@
> [...]
> +
> +-    set(qdoc_bin "${doc_tools_bin}/qdoc${CMAKE_EXECUTABLE_SUFFIX}")
> +-    set(qtattributionsscanner_bin "${doc_tools_libexec}/qtattributionsscanner${CMAKE_EXECUTABLE_SUFFIX}")
> +-    set(qhelpgenerator_bin "${doc_tools_libexec}/qhelpgenerator${CMAKE_EXECUTABLE_SUFFIX}")
> ++    set(tool_dependencies_enabled FALSE)
> ++    set(qdoc_bin "qdoc${CMAKE_EXECUTABLE_SUFFIX}")
> ++    set(qtattributionsscanner_bin "qtattributionsscanner${CMAKE_EXECUTABLE_SUFFIX}")
> ++    set(qhelpgenerator_bin "qhelpgenerator${CMAKE_EXECUTABLE_SUFFIX}")

We should have some sort of search logic, to locate the tools in `QTTOOLSPATH` first, then fallback to `PATH` if none found.
