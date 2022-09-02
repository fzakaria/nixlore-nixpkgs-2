From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] debug qtc.qbs qtcreator.pri - patch
Date: Fri, 02 Sep 2022 20:01:34 +0000
Message-ID: <189504.patch.eb5bf982d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/eb5bf982d8e7a03b77db680a6bdb9384b360495f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/qtc.qbs       | 3 +--
 pkgs/development/tools/qtcreator/qtcreator.pri | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/qtc.qbs b/pkgs/development/tools/qtcreator/qtc.qbs
index 527bfe5e6ddf..f745957b4a4a 100644
--- a/pkgs/development/tools/qtcreator/qtc.qbs
+++ b/pkgs/development/tools/qtcreator/qtc.qbs
@@ -86,8 +86,7 @@ Module {
                                                          '/' + ide_plugin_path) + '"',
         'RELATIVE_LIBEXEC_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
                                                           '/' + ide_libexec_path) + '"',
-        'RELATIVE_DATA_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
-                                                       '/' + ide_data_path) + '"',
+        'RELATIVE_DATA_PATH="/RELATIVE_DATA_PATH/from/qtc.qbs"',
         'RELATIVE_DOC_PATH="' + FileInfo.relativePath('/' + ide_bin_path, '/' + ide_doc_path) + '"',
         "QT_NO_CAST_TO_ASCII",
         "QT_RESTRICTED_CAST_FROM_ASCII",
diff --git a/pkgs/development/tools/qtcreator/qtcreator.pri b/pkgs/development/tools/qtcreator/qtcreator.pri
index a03d88ad310c..1685d556f3c2 100644
--- a/pkgs/development/tools/qtcreator/qtcreator.pri
+++ b/pkgs/development/tools/qtcreator/qtcreator.pri
@@ -153,7 +153,7 @@ gcc:!clang: QMAKE_CXXFLAGS += -Wno-noexcept-type
 
 RELATIVE_PLUGIN_PATH = $$relative_path($$IDE_PLUGIN_PATH, $$IDE_BIN_PATH)
 RELATIVE_LIBEXEC_PATH = $$relative_path($$IDE_LIBEXEC_PATH, $$IDE_BIN_PATH)
-RELATIVE_DATA_PATH = $$relative_path($$IDE_DATA_PATH, $$IDE_BIN_PATH)
+RELATIVE_DATA_PATH = "/RELATIVE_DATA_PATH/from/qtcreator.pri"
 RELATIVE_DOC_PATH = $$relative_path($$IDE_DOC_PATH, $$IDE_BIN_PATH)
 DEFINES += $$shell_quote(RELATIVE_PLUGIN_PATH=\"$$RELATIVE_PLUGIN_PATH\")
 DEFINES += $$shell_quote(RELATIVE_LIBEXEC_PATH=\"$$RELATIVE_LIBEXEC_PATH\")
