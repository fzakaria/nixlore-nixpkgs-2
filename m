From: "kekrby" <kekrby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/build-support/fetchpartial: init
Date: Sat, 27 Aug 2022 09:42:34 +0000
Message-ID: <188478.patch.c8e5d1f0eb36@nixpkgs.nixlore.dev>
In-Reply-To: <188478@nixpkgs.nixlore.dev>
References: <188478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188478/commits/c8e5d1f0eb3665934c36547c8697c5b1e17f98d3
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md            |  5 +++++
 pkgs/build-support/fetchpartial/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 25 insertions(+)
 create mode 100644 pkgs/build-support/fetchpartial/default.nix

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index 12d8a5d887fd..670b90504024 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -163,3 +163,8 @@ or "hg"), `domain` and `fetchSubmodules`.
 If `fetchSubmodules` is `true`, `fetchFromSourcehut` uses `fetchgit`
 or `fetchhg` with `fetchSubmodules` or `fetchSubrepos` set to `true`,
 respectively. Otherwise, the fetcher uses `fetchzip`.
+
+## `fetchPartial` {#fetchpartial}
+
+This is used when you only want to fetch a single file from a huge zip archive. It expects `url`, `file` and `sha256` as arguments.
+Note that the sever where `url` is hosted must support HTTP range requests.
diff --git a/pkgs/build-support/fetchpartial/default.nix b/pkgs/build-support/fetchpartial/default.nix
new file mode 100644
index 000000000000..b7a1783a4d2e
--- /dev/null
+++ b/pkgs/build-support/fetchpartial/default.nix
@@ -0,0 +1,18 @@
+{ lib, stdenvNoCC, partialzip-rs, cacert }:
+
+{ url, file, sha256 }:
+
+ stdenvNoCC.mkDerivation {
+  name = file;
+  nativeBuildInputs = [ partialzip-rs ];
+
+  buildCommand = ''
+    partialzip download ${url} ${file} "$out"
+  '';
+
+  outputHashMode = "flat";
+  outputHashAlgo = "sha256";
+  outputHash = sha256;
+
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 705238b604ba..5280e4d8233e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -851,6 +851,8 @@ with pkgs;
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
+  fetchPartial = callPackage ../build-support/fetchpartial { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;
