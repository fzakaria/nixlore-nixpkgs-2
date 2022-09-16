From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] vosk-server: init at unstable-2022-04-01
Date: Fri, 16 Sep 2022 13:50:12 +0000
Message-ID: <191497.patch.02895c2fb7a5@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/02895c2fb7a58618fdf71ab2fd9b71105f101f12
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/vosk-server/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/audio/vosk-server/default.nix

diff --git a/pkgs/tools/audio/vosk-server/default.nix b/pkgs/tools/audio/vosk-server/default.nix
new file mode 100644
index 000000000000..3104239a06e4
--- /dev/null
+++ b/pkgs/tools/audio/vosk-server/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonApplication, fetchFromGitHub, vosk }:
+
+buildPythonApplication rec {
+  pname = "vosk-server";
+  version = "unstable-2022-04-01";
+
+  src = fetchFromGitHub {
+    owner = "alphacep";
+    repo = pname;
+    rev = "1ef2052573fb75a0ebca3458279a89c613383d99";
+    sha256 = "sha256-0hHHJLQfCWetfB+ab6O6B700sTjs9nsLeldcTWUfvrY=";
+  };
+
+  sourceRoot = "source/websocket";
+
+  format = "custom";
+
+  propagatedBuildInputs = [ vosk ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D asr_server.py $out/bin/vosk-server
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://alphacephei.com/vosk/server";
+    description = "Server for highly accurate offline speech recognition using Kaldi and Vosk";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sbruder ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52453b9b4763..356626544220 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12092,6 +12092,8 @@ with pkgs;
 
   vosk = callPackage ../tools/audio/vosk { };
 
+  vosk-server = python3Packages.callPackage ../tools/audio/vosk-server { };
+
   vpnc = callPackage ../tools/networking/vpnc { };
 
   vpnc-scripts = callPackage ../tools/networking/vpnc-scripts { };
