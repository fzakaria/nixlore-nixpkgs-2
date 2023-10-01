From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] amap: init at 5.4
Date: Sun, 01 Oct 2023 06:20:36 +0000
Message-ID: <258344.patch.7015c36a1005@nixpkgs.nixlore.dev>
In-Reply-To: <258344@nixpkgs.nixlore.dev>
References: <258344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258344/commits/7015c36a1005a58de5cf1e51eeb316c86527fff2
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amap/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/am/amap/package.nix

diff --git a/pkgs/by-name/am/amap/package.nix b/pkgs/by-name/am/amap/package.nix
new file mode 100644
index 000000000000..bee6d779d5c3
--- /dev/null
+++ b/pkgs/by-name/am/amap/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, pkgs
+, fetchFromGitLab
+}:
+
+stdenv.mkDerivation rec {
+  pname = "amap";
+  version = "5.4-4kali3";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "amap";
+    rev = "kali/${version}";
+    hash = "sha256-lLx9oeSgGpDl3FfKxaVQzZoEwrCPrBHM6MGIKAD5h4U=";
+  };
+
+  configurePhase = ''
+    ./configure --prefix=$out
+  '';
+
+  nativeBuildInputs = with pkgs; [
+    autoconf
+    automake
+  ];
+
+  buildInputs = with pkgs; [
+    libuecc
+  ];
+
+  meta = with lib; {
+    description = "A next generation scanning tool";
+    homepage = "https://gitlab.com/kalilinux/packages/amap";
+    changelog = "https://gitlab.com/packages/amap/-/blob/${src.rev}/CHANGES";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ octodi ];
+    mainProgram = "amap";
+  };
+}
