From: "arrie78" <arrie78@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trident-editor: init at 1.0.0
Date: Thu, 07 Sep 2023 00:51:21 +0000
Message-ID: <253753.patch.2db85bb54593@nixpkgs.nixlore.dev>
In-Reply-To: <253753@nixpkgs.nixlore.dev>
References: <253753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253753/commits/2db85bb54593ca8425a7a50fad9d056e72109a69
X-GitHub-Login: acandoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trident-editor/package.nix | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/tr/trident-editor/package.nix

diff --git a/pkgs/by-name/tr/trident-editor/package.nix b/pkgs/by-name/tr/trident-editor/package.nix
new file mode 100644
index 000000000000..f85e20df28c4
--- /dev/null
+++ b/pkgs/by-name/tr/trident-editor/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, ncurses5, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "trident-editor";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "LordOfTrident";
+    repo = "trident-editor";
+    rev = "v${version}";
+    hash = "sha256-fOzBo7oEeOY4ccTClHGNgKIzE48QR+JDYWt3iYaUhl0=";
+  };
+
+  nativeBuildInputs = [ ncurses5 ];
+  buildInputs = [ ncurses5 ];
+
+  buildPhase = ''
+    mkdir -p bin
+    g++ -g src/*.cc -o bin/app -O3 -s -std=c++17 -lstdc++fs -lncursesw
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/app $out/bin/tr-ed
+  '';
+
+  meta = with lib; {
+    description = "A free terminal text editor for Linux";
+    homepage = "https://github.com/LordOfTrident/trident-editor";
+    license = licenses.gpl3Only;
+    mainProgram = "tr-ed";
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ arrie78 ];
+  };
+}
