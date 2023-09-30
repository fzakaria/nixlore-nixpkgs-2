From: "Red Flag" <rflg@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lizard: init at 1.0
Date: Sat, 30 Sep 2023 09:11:45 +0000
Message-ID: <258167.patch.2c3711176174@nixpkgs.nixlore.dev>
In-Reply-To: <258167@nixpkgs.nixlore.dev>
References: <258167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258167/commits/2c37111761748152206ed48cd06ffd3072afe754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lizard/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/lizard/package.nix

diff --git a/pkgs/by-name/li/lizard/package.nix b/pkgs/by-name/li/lizard/package.nix
new file mode 100644
index 000000000000..deb67792ec86
--- /dev/null
+++ b/pkgs/by-name/li/lizard/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lizard";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "inikep";
+    repo = "lizard";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Tsp6+49PK+tXoe5rTIMHTkBeRGQMbyzzMrz0skwnlZc=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "An efficient compressor with very fast decompression";
+    homepage = "https://github.com/inikep/lizard";
+    license = with licenses; [ bsd2 gpl2Plus ];
+    maintainers = with maintainers; [ rflg ];
+    platforms = platforms.all;
+  };
+})
