From: "Red Flag" <rflg@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lizard: init at 1.0
Date: Mon, 02 Oct 2023 05:21:01 +0000
Message-ID: <258522.patch.751668619ffa@nixpkgs.nixlore.dev>
In-Reply-To: <258522@nixpkgs.nixlore.dev>
References: <258522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258522/commits/751668619ffa5180ffbb2b7f0ae61b5e3e9d2070
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lizard/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/lizard/package.nix

diff --git a/pkgs/by-name/li/lizard/package.nix b/pkgs/by-name/li/lizard/package.nix
new file mode 100644
index 000000000000..114f5adcee4a
--- /dev/null
+++ b/pkgs/by-name/li/lizard/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lizard";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "inikep";
+    repo = "lizard";
+    rev = "v${version}";
+    hash = "sha256-Tsp6+49PK+tXoe5rTIMHTkBeRGQMbyzzMrz0skwnlZc=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "An efficient compressor with very fast decompression.";
+    homepage = "https://github.com/inikep/lizard";
+    changelog = "https://github.com/inikep/lizard/blob/${src.rev}/NEWS";
+    license = with licenses; [ bsd2 gpl2Plus ];
+    maintainers = with maintainers; [ rflg ];
+    platforms = platforms.all;
+  };
+}
