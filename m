From: =?utf-8?q?Joosep_J=C3=A4=C3=A4ger?= <joosep.jaager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamtinkerlaunch init at version 10.0
Date: Sun, 26 Jun 2022 14:31:21 +0000
Message-ID: <179195.patch.b6192b0f5b97@nixpkgs.nixlore.dev>
In-Reply-To: <179195@nixpkgs.nixlore.dev>
References: <179195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179195/commits/b6192b0f5b97d98dd4fef2c781c8a52df03295f9
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../steamtinkerlaunch/steamtinkerlaunch.nix   | 29 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/games/steamtinkerlaunch/steamtinkerlaunch.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b20b473dc679..fb498e9c52bf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14392,4 +14392,10 @@
     github = "melias122";
     githubId = 1027766;
   };
+  Soupstraw = {
+    name = "Joosep Jääger";
+    email = "joosep.jaager@gmail.com";
+    github = "Soupstraw";
+    githubId = 6863341;
+  };
 }
diff --git a/pkgs/tools/games/steamtinkerlaunch/steamtinkerlaunch.nix b/pkgs/tools/games/steamtinkerlaunch/steamtinkerlaunch.nix
new file mode 100644
index 000000000000..6c267270bc39
--- /dev/null
+++ b/pkgs/tools/games/steamtinkerlaunch/steamtinkerlaunch.nix
@@ -0,0 +1,29 @@
+{ stdenv, pkgs, xdotool, makeWrapper, xorg, unixtools, yad }:
+with pkgs;
+
+stdenv.mkDerivation {
+  name = "steamtinkerlaunch";
+  src = fetchFromGitHub {
+    owner = "frostworx";
+    repo = "steamtinkerlaunch";
+    rev = "39bacab0c2bf1a9338e7385b4035753c0a197907";
+    sha256 = "Fa7DXEIi9MIwj+48eGPE/sKfgy6aOZiWyJ0KrbHuhyQ=";
+  };
+
+  buildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    PREFIX="$out" make install
+    wrapProgram $out/bin/steamtinkerlaunch \
+      --prefix PATH : ${lib.makeBinPath [xdotool xorg.xwininfo unixtools.xxd yad]}
+  '';
+
+  meta = {
+    description = "Wrapper tool for use with the Steam client which allows customizing and start tools and options for games quickly on the fly";
+    homepage = "https://github.com/frostworx/steamtinkerlaunch";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ Soupstraw ];
+  };
+}
