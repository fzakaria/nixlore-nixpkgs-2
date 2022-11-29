From: "Yorwba" <yorwb4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] open-jtalk: init at 1.11
Date: Tue, 29 Nov 2022 14:16:17 +0000
Message-ID: <203607.patch.f8cc7e4604b3@nixpkgs.nixlore.dev>
In-Reply-To: <203607@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607/commits/f8cc7e4604b3db9a2b86e978bd6da7dfec243dea
X-GitHub-Login: Yorwba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-jtalk/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/open-jtalk/package.nix

diff --git a/pkgs/by-name/op/open-jtalk/package.nix b/pkgs/by-name/op/open-jtalk/package.nix
new file mode 100644
index 000000000000..ee54c8e97a3c
--- /dev/null
+++ b/pkgs/by-name/op/open-jtalk/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  hts-engine,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "open-jtalk";
+  version = "1.11";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/open-jtalk/Open%20JTalk/open_jtalk-${version}/open_jtalk-${version}.tar.gz";
+    sha256 = "sha256-IP3GrrbHV4ZgNKvBdYIFc9tD5ChHB8hm/NAsjsGN5x8=";
+  };
+
+  buildInputs = [ hts-engine ];
+
+  configureFlags = [
+    "--with-hts-engine-header-path=${hts-engine}/include"
+    "--with-hts-engine-library-path=${hts-engine}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Japanese text-to-speech synthesis system";
+    homepage = "https://open-jtalk.sourceforge.net/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ yorwba ];
+  };
+}
