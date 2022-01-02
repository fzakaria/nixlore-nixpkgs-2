From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 02 Jan 2022 20:38:25 +0000
Message-ID: <153255.patch.36cdb6f4e3f6@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255/commits/36cdb6f4e3f6808e9ad4d0d909b1f8fe6204ea4a
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/fake-background-webcam/package.nix     | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/fa/fake-background-webcam/package.nix

diff --git a/pkgs/by-name/fa/fake-background-webcam/package.nix b/pkgs/by-name/fa/fake-background-webcam/package.nix
new file mode 100644
index 000000000000..4b1cc408e3d6
--- /dev/null
+++ b/pkgs/by-name/fa/fake-background-webcam/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, python310
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "fake-background-webcam";
+  version = "0-unstable-2023-05-15";
+
+  src = fetchFromGitHub {
+    owner = "fangfufu";
+    repo = "Linux-Fake-Background-Webcam";
+    rev = "6aa175443a6498bfd977e6472a1696911ba821fb";
+    hash = "sha256-EhhrmBoGvmqZ5uBDLCTs3rDwOVKMGq/sxJCH7JVmP+0=";
+  };
+
+  buildInputs = [
+    (python310.withPackages (ps: with ps; [
+      numpy
+      requests
+      requests-unixsocket
+      aiohttp
+      inotify-simple
+      pyfakewebcam
+      configargparse
+      cmapy
+      mediapipe-bin
+    ]))
+  ];
+
+  postPatch = ''
+    export images="$out/share/$pname"
+    substituteInPlace fake.py \
+      --replace-fail '"foreground.jpg"' "'$images/foreground.jpg'" \
+      --replace-fail '"background.jpg"' "'$images/background.jpg'"
+  '';
+
+  installPhase = ''
+    install -Dm0777 fake.py $out/bin/$pname
+    install -Dt $images foreground.jpg background.jpg
+    install -Dt $out/share/systemd/user systemd-user/fakecam.service
+  '';
+
+  meta = with lib;{
+    homepage = "https://github.com/fangfufu/Linux-Fake-Background-Webcam";
+    license = licenses.gpl3Only;
+    description = "Virtual background-replacing camera";
+    mantainers = with mantainers;[ pasqui023 ];
+  };
+}
