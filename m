From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] qarma: init 2021-10-05
Date: Sat, 16 Oct 2021 14:44:59 +0000
Message-ID: <141883.patch.ba5335001de9@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/ba5335001de9619bb412d300d0b79c59c0828a40
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qarma/default.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/qarma/default.nix

diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
new file mode 100644
index 000000000000..34b2db9b498d
--- /dev/null
+++ b/pkgs/tools/misc/qarma/default.nix
@@ -0,0 +1,35 @@
+{ mkDerivation
+, lib
+, fetchFromGitHub
+, wrapQtAppsHook
+, qtbase
+, qmake
+, qtx11extras
+}:
+
+mkDerivation rec {
+  pname = "qarma";
+  version = "2021-10-05";
+
+  src = fetchFromGitHub {
+    owner = "luebking";
+    repo = pname;
+    rev = "605ea4213406718ba869dd146875195e57488786";
+    sha256 = "KFoFywFeGqNmE1y49DrXJZ1jIK5jMOCOspkkFME+DR8=";
+  };
+
+  postPatch = ''
+    sed -i.bak -E "s,(target\.path \+=) /usr/bin,\1 $out/bin," qarma.pro
+  '';
+
+  buildInputs = [ qtbase qtx11extras ];
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+
+  meta = with lib; {
+    description = "CLI tool to create GUI dialogs with Qt";
+    homepage = "https://github.com/luebking/qarma";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
