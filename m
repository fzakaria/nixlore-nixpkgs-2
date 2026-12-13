From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bibletime
Date: Sun, 13 Dec 2026 15:28:17 +0000
Message-ID: <601897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601897
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

`nix build --no-link nixpkgs/nixos-26.11#bibletime` today on x86-64_linux builder

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-26.11/nixpkgs.bibletime.x86_64-linux

### Relevant log output
```console
[ 89%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/btfontsettings.cpp.o
[ 90%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/btshortcutsdialog.cpp.o
[ 90%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/btshortcutseditor.cpp.o
[ 90%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/btstandardworkstab.cpp.o
[ 91%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/bttextfilterstab.cpp.o
[ 91%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/bttexttospeechsettings.cpp.o
/build/source/src/frontend/searchdialog/csearchresultview.cpp: In member function 'virtual QMimeData* Search::CSearchResultView::mimeData(const QList<QTreeWidgetItem*>&) const':
/build/source/src/frontend/searchdialog/csearchresultview.cpp:230:25: error: call of overloaded 'append(<brace-enclosed initializer list>)' is ambiguous
  230 |         bookmarks.append({m_module->name(), i->text(0), {}});
      |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  • there are 4 candidates
In file included from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qobject.h:14,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qwidget.h:10,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qframe.h:9,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qabstractscrollarea.h:9,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qabstractitemview.h:9,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qtreeview.h:9,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/qtreewidget.h:8,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets/QTreeWidget:1,
                 from /build/source/src/frontend/searchdialog/csearchresultview.h:15,
                 from /build/source/src/frontend/searchdialog/csearchresultview.cpp:13:
    • candidate 1: 'void QList<T>::append(parameter_type) [with T = BookmarkItem; parameter_type = const BookmarkItem&]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:531:10:
        531 |     void append(parameter_type t) { emplaceBack(t); }
            |          ^~~~~~
    • candidate 2: 'void QList<T>::append(rvalue_ref) [with T = BookmarkItem; rvalue_ref = BookmarkItem&&]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:533:10:
        533 |     void append(rvalue_ref t)
            |          ^~~~~~
    • candidate 3: 'void QList<T>::append(const QList<T>&) [with T = BookmarkItem]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:541:10:
        541 |     void append(const QList<T> &l)
            |          ^~~~~~
    • candidate 4: 'void QList<T>::append(QList<T>&&) [with T = BookmarkItem]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:934:13:
        934 | inline void QList<T>::append(QList<T> &&other)
            |             ^~~~~~~~
[ 92%] Building CXX object CMakeFiles/bibletime.dir/src/frontend/settingsdialogs/cacceleratorsettings.cpp.o
make[2]: *** [CMakeFiles/bibletime.dir/build.make:2039: CMakeFiles/bibletime.dir/src/frontend/searchdialog/csearchresultview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:203: CMakeFiles/bibletime.dir/all] Error 2
make: *** [Makefile:139: all] Error 2
```
### Additional context

I assume bug came with an upgrade of a Qt dependency, through not sure. I'm currently trying to bisect the error in nixpkgs

Can be fixed by applying following patch via overlay:
```nix
{ ... }@flakeArg:
{ ... }@systemArg:
final: prev: {
  bibletime = prev.bibletime.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./patch.patch ];
  });
}
```
```diff
diff --git a/src/frontend/searchdialog/csearchresultview.cpp b/src/frontend/searchdialog/csearchresultview.cpp
--- a/src/frontend/searchdialog/csearchresultview.cpp
+++ b/src/frontend/searchdialog/csearchresultview.cpp
@@ -226,7 +226,7 @@ CSearchResultView::mimeData(QList<QTreeWidgetItem *> const & items) const {
     if (items.empty())
         return nullptr;
     BTMimeData::ItemList bookmarks;
     for (auto const * const i : items)
-        bookmarks.append({m_module->name(), i->text(0), {}});
+        bookmarks.append(BookmarkItem(m_module->name(), i->text(0), {}));
     return new BTMimeData(std::move(bookmarks));
 }
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261120.ab5c18f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/qv140gjrmx7v3w48iy8v5f16p11zjxa1-source`

### Notify maintainers

@skohtv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601897
