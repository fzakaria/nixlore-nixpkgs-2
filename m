From: "Neon-44" <78902360+Neon-44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] added steam-devices package
Date: Tue, 31 Jan 2023 15:55:46 +0000
Message-ID: <213799.patch.5d437bb0fa68@nixpkgs.nixlore.dev>
In-Reply-To: <213799@nixpkgs.nixlore.dev>
References: <213799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213799/commits/5d437bb0fa683b1a87cdf62c7fa22eef5dbc0f1a
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steam-devices/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/tools/games/steam-devices/default.nix

diff --git a/pkgs/tools/games/steam-devices/default.nix b/pkgs/tools/games/steam-devices/default.nix
new file mode 100644
index 000000000000..aa4ae3720186
--- /dev/null
+++ b/pkgs/tools/games/steam-devices/default.nix
@@ -0,0 +1,18 @@
+{stdenvNoCC, fetchFromGitHub, ...}:
+
+stdenvNoCC.mkDerivation rec {
+    pname = "steam-devices";
+    version = "20210825";
+
+    src = fetchFromGitHub{
+        owner = "ValveSoftware";
+        repo = "steam-devices";
+        rev = "d87ef558408c5e7a1a793d738db4c9dc2cb5f8fa";
+        sha256 = "pNAmXfj7PK/QHypSYFKCTSl7+rrCFlVRACm49FV+Efs=";
+    };
+
+    installPhase = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp *.rules $out/lib/udev/rules.d
+    '';
+}
