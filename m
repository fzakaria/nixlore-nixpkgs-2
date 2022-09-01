From: "nanashi0x74" <rian.lindenberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] flutter: regenerate disable-auto-update.patch
Date: Thu, 01 Sep 2022 19:33:17 +0000
Message-ID: <189338.patch.bd0f733ce11f@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338/commits/bd0f733ce11fc3cca3a32d39ed51ae23440f434a
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/patches/disable-auto-update.patch          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/flutter/patches/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/disable-auto-update.patch
index e799f6e1550b..21b676a2af39 100644
--- a/pkgs/development/compilers/flutter/patches/disable-auto-update.patch
+++ b/pkgs/development/compilers/flutter/patches/disable-auto-update.patch
@@ -1,10 +1,10 @@
 diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
-index 05cba4393b..2a775bf24f 100644
+index ab746724e9..1087983c87 100644
 --- a/bin/internal/shared.sh
 +++ b/bin/internal/shared.sh
-@@ -217,8 +217,6 @@ function shared::execute() {
-   # FLUTTER_TOOL_ARGS="--enable-asserts $FLUTTER_TOOL_ARGS"
-   # FLUTTER_TOOL_ARGS="$FLUTTER_TOOL_ARGS --observe=65432"
+@@ -215,8 +215,6 @@ function shared::execute() {
+     exit 1
+   fi
  
 -  upgrade_flutter 7< "$PROG_NAME"
 -
@@ -12,7 +12,7 @@ index 05cba4393b..2a775bf24f 100644
    case "$BIN_NAME" in
      flutter*)
 diff --git a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
-index 396756808e..d324a6df59 100644
+index 738fef987d..03a152e64f 100644
 --- a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
 +++ b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
 @@ -241,7 +241,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
