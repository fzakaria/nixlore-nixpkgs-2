From: "Yorwba" <yorwb4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hts-engine: init at 1.10
Date: Tue, 29 Nov 2022 14:16:16 +0000
Message-ID: <203607.patch.9965c1492255@nixpkgs.nixlore.dev>
In-Reply-To: <203607@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607/commits/9965c14922553fd23430e3ec2a5e4ac9158d921e
X-GitHub-Login: Yorwba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/hts-engine/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ht/hts-engine/package.nix

diff --git a/pkgs/by-name/ht/hts-engine/package.nix b/pkgs/by-name/ht/hts-engine/package.nix
new file mode 100644
index 000000000000..85e24a7db436
--- /dev/null
+++ b/pkgs/by-name/ht/hts-engine/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hts-engine";
+  version = "1.10";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/hts-engine/hts_engine%20API/hts_engine_API-${version}/hts_engine_API-${version}.tar.gz";
+    sha256 = "sha256-4hMr5YYNj7SkYL52ZFTP18PiHPZ7UJxI4YBP6rFJaPc=";
+  };
+
+  meta = with lib; {
+    description = "HMM-based speech synthesis engine";
+    homepage = "https://hts-engine.sourceforge.net/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ yorwba ];
+  };
+}
