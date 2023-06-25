From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Sun, 25 Jun 2023 16:17:10 +0000
Message-ID: <239487.c1606147602@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1606147602
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qttools provides a qt plugin `libqquickwidget.so`，so wrapQtAppsHook will add `qttools` to ‘QT_PLUGIN_PATH’ automatically，Unfortunately, the packaging of qttools is not subdivided, all output is almost in one package，this leads to the addition of unnecessary runtime dependencies. ( Actually even `libqquickwidget.so` may not be needed

`llvm/clang` is required by `qdoc` and `lupdate`, 

https://wiki.qt.io/Lupdate_clang-based_c%2B%2B_parser
https://doc.qt.io/qt-6/01-qdoc-manual.html


lupdate seems to be just a optional feature dependency on clang，but  `remove-references-to` is not feasible，we have to recompile to disable this feature
```
./result/bin/lupdate: error while loading shared libraries: libclang.so.11.1: cannot open shared object file: No such file or directory
```

Splitting into multiple packages should be a better solution，qdoc/lupdate are often used to generate documentation/translations, almost no packages runtime depends on them

This pr should solve the problem of qalculate-qt：https://github.com/NixOS/nixpkgs/pull/239781 but this may cause some packages fail to find lupdate.， it‘s not an elegant solution
