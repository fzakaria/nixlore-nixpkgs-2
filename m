From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plrust: init at 1.2.6
Date: Thu, 05 Oct 2023 08:54:09 +0000
Message-ID: <259146.patch.3ee5ddf85827@nixpkgs.nixlore.dev>
In-Reply-To: <259146@nixpkgs.nixlore.dev>
References: <259146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259146/commits/3ee5ddf85827ae9308284259a075aee440e347b3
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/pl/plrust/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pl/plrust/package.nix

diff --git a/pkgs/by-name/pl/plrust/package.nix b/pkgs/by-name/pl/plrust/package.nix
new file mode 100644
index 000000000000..4d8e43312114
--- /dev/null
+++ b/pkgs/by-name/pl/plrust/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, cmake
+, pkg-config
+, zlib
+, darwin
+, libiconv
+, pg16 ? true
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "plrust";
+  version = "1.2.6";
+
+  src = fetchFromGitHub {
+    owner = "tcdi";
+    repo = "plrust";
+    rev = "v${version}";
+    hash = "sha256-zHTsMDSXRybFARKTtTldZL35wAVbP8Vhm/zweAswYmo=";
+  };
+
+  cargoHash = "sha256-CVZ1YTrdqPBqiYXgVJn+jR1Tny8qlHV4dczF6uVYZyg=";
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ zlib ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional pg16 "pg16";
+
+  meta = with lib; {
+    description = "";
+    homepage = "";
+    license = licenses.mit; # FIXME
+    # mainProgram = "plrust?";
+    maintainers = with maintainers; [ cafkafk ];
+    platforms = platforms.unix ++ platforms.windows; # FIXME
+  };
+}
