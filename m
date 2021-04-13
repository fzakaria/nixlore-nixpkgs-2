From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qutebrowser: remove unused patch
Date: Tue, 13 Apr 2021 22:13:46 +0000
Message-ID: <119376.patch.3c12f2d82303@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376/commits/3c12f2d82303eac086d099ea269a1c9e2fae1208
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qutebrowser/qtwebengine-library-path.patch  | 17 -----------------
 1 file changed, 17 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch

diff --git a/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch b/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch
deleted file mode 100644
index c12a64675305..000000000000
--- a/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/qutebrowser/misc/elf.py b/qutebrowser/misc/elf.py
-index 307d3b4ac..76df8eb88 100644
---- a/qutebrowser/misc/elf.py
-+++ b/qutebrowser/misc/elf.py
-@@ -310,11 +310,7 @@ def _parse_from_file(f: IO[bytes]) -> Versions:
- 
- def parse_webenginecore() -> Optional[Versions]:
-     """Parse the QtWebEngineCore library file."""
--    if version.is_flatpak():
--        # Flatpak has Qt in /usr/lib/x86_64-linux-gnu, but QtWebEngine in /app/lib.
--        library_path = pathlib.Path("/app/lib")
--    else:
--        library_path = pathlib.Path(QLibraryInfo.location(QLibraryInfo.LibrariesPath))
-+    library_path = pathlib.Path('@qtwebengine@/lib')
- 
-     library_name = sorted(library_path.glob('libQt5WebEngineCore.so*'))
-     if not library_name:
