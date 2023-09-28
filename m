From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Thu, 28 Sep 2023 22:58:25 +0000
Message-ID: <257927.patch.db80283c3644@nixpkgs.nixlore.dev>
In-Reply-To: <257927@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927/commits/db80283c3644799cb099616818d1fb00e01e832f
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was previously included in tt-rss,
but was split in its own separate repo on 2022-12-13
https://github.com/tt-rss/tt-rss/commit/8ea537123d1cef38f25f9fbe92e3a9c0f89de55a
---
 .../tt-rss-plugin-af-readability/package.nix  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-rss-plugin-af-readability/package.nix

diff --git a/pkgs/by-name/tt/tt-rss-plugin-af-readability/package.nix b/pkgs/by-name/tt/tt-rss-plugin-af-readability/package.nix
new file mode 100644
index 000000000000..e7019b32004e
--- /dev/null
+++ b/pkgs/by-name/tt/tt-rss-plugin-af-readability/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tt-rss,
+}:
+
+stdenv.mkDerivation {
+  pname = "tt-rss-plugin-af-readability";
+  version = "unstable-2025-10-16";
+
+  src = fetchFromGitHub {
+    owner = "tt-rss";
+    repo = "tt-rss-plugin-af-readability";
+    rev = "fce528aa69c2a7193fb7eb3a3cd9dd17885d6ab6";
+    hash = "sha256-3rxrICtm6+ujlBHj5Su2sSEq3lgiHhQMJ/OVfzhzYXA=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/af_readability
+
+    cp -a * $out/af_readability/
+  '';
+
+  meta = {
+    description = "Plugin for TT-RSS to inline article content using Readability";
+    license = lib.licenses.gpl3;
+    homepage = "https://github.com/tt-rss/tt-rss-plugin-af-readability/";
+    maintainers = with lib.maintainers; [ gdamjan ];
+    inherit (tt-rss.meta) platforms;
+  };
+}
