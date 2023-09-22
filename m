From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] doc/go: add section about cross-compilation
Date: Fri, 22 Sep 2023 20:44:02 +0000
Message-ID: <256761.patch.08ddae359c43@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/08ddae359c43495a5e8365507e9c36e0e4d1cd5d
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 7fd38a7d21c5..80168a5499c3 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -164,3 +164,19 @@ Specified as a string or list of strings. Limits the builder from building child
 ### `excludedPackages` {#var-go-excludedPackages}
 
 Specified as a string or list of strings. Causes the builder to skip building child packages that match any of the provided values. If `excludedPackages` is not specified, all child packages will be built.
+
+## Cross compilation {#ssec-go-cross-compilation}
+
+By default, Go packages are compiled for the host platform, just like any other
+package is. That is, `GOOS`, `GOARCH` and other environment variables passed to
+Go toolchain are computed from `stdenv.hostPlatform`. It is possible to
+customize them, for example, to fine-tune architecture-specific environment
+variables:
+
+```nix
+import <nixpkgs> {
+  crossSystem = (import <nixpkgs/lib>).systems.examples.gnu32 // {
+    goPlatform.GO386 = "softfloat";
+  };
+}
+```
