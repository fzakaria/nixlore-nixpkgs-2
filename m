From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGo{Module,Package}: add defaultLdflags `-s -w`
Date: Sun, 24 Jul 2022 22:29:51 +0000
Message-ID: <182743.patch.c6d8430c26e8@nixpkgs.nixlore.dev>
In-Reply-To: <182743@nixpkgs.nixlore.dev>
References: <182743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182743/commits/c6d8430c26e894ca72420502d9a316cdc750236b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://pkg.go.dev/cmd/link
>-s
> Omit the symbol table and debug information.
>-w
> Omit the DWARF symbol table.
---
 doc/languages-frameworks/go.section.md           | 9 ++++++++-
 pkgs/development/go-modules/generic/default.nix  | 5 +++++
 pkgs/development/go-packages/generic/default.nix | 5 +++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 9c67a514335e..8745226a2277 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -115,12 +115,19 @@ Arguments to pass to the Go linker tool via the `-ldflags` argument of `go build
 
 ```nix
   ldflags = [
-    "-s" "-w"
     "-X main.Version=${version}"
     "-X main.Commit=${version}"
   ];
 ```
 
+### `defaultLdflags` {#var-go-defaultLdflags}
+
+`-s` and `-w` are set by default for `ldflags`, they can be disabled via `defaultLdflags`. For example:
+
+```nix
+  defaultLdflags = false;
+```
+
 ### `tags` {#var-go-tags}
 
 Arguments to pass to the Go via the `-tags` argument of `go build`. For example:
diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 0ecdc9acc39f..cf73d6ae6f52 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -9,6 +9,8 @@
 
 # Go linker flags, passed to go via -ldflags
 , ldflags ? []
+# set `-s` `-w` ldflags
+, defaultLdflags ? true
 
 # Go tags, passed to go via -tag
 , tags ? []
@@ -145,6 +147,9 @@ let
     GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
     inherit CGO_ENABLED;
 
+    # need to use both -s and -w for consistency across all platforms
+    ldflags = (args.ldflags or []) ++ lib.optionals defaultLdflags [ "-s" "-w" ];
+
     configurePhase = args.configurePhase or ''
       runHook preConfigure
 
diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 56c8ceeca15f..429a7358b1ee 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -9,6 +9,8 @@
 
 # Go linker flags, passed to go via -ldflags
 , ldflags ? []
+# set `-s` `-w` ldflags
+, defaultLdflags ? true
 
 # Go tags, passed to go via -tag
 , tags ? []
@@ -97,6 +99,9 @@ let
     GO111MODULE = "off";
     GOFLAGS = lib.optionals (!allowGoReference) [ "-trimpath" ];
 
+    # need to use both -s and -w for consistency across all platforms
+    ldflags = (args.ldflags or []) ++ lib.optionals defaultLdflags [ "-s" "-w" ];
+
     GOARM = toString (lib.intersectLists [(stdenv.hostPlatform.parsed.cpu.version or "")] ["5" "6" "7"]);
 
     configurePhase = args.configurePhase or ''
