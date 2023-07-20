From: "IceDBorn" <github.envenomed@dralias.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipewire-screenaudio: init at 0.3.2
Date: Thu, 20 Jul 2023 18:06:30 +0000
Message-ID: <244538.patch.3c5b0404ed7c@nixpkgs.nixlore.dev>
In-Reply-To: <244538@nixpkgs.nixlore.dev>
References: <244538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244538/commits/3c5b0404ed7c3fd204a89e0884c9c7718d699276
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pipewire-screenaudio/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/pipewire-screenaudio/default.nix

diff --git a/pkgs/applications/misc/pipewire-screenaudio/default.nix b/pkgs/applications/misc/pipewire-screenaudio/default.nix
new file mode 100644
index 000000000000..b9e85a34d354
--- /dev/null
+++ b/pkgs/applications/misc/pipewire-screenaudio/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gawk
+, hexdump
+, jq
+, pipewire
+, psmisc
+}:
+stdenvNoCC.mkDerivation rec {
+  name = "pipewire-screenaudio";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "IceDBorn";
+    repo = "pipewire-screenaudio";
+    rev = version;
+    hash = "sha256-aqQkllnYqL6KvrZiRdhp9QzkhhI+Ey2SRSpHL1DkL6o=";
+  };
+
+  buildInputs = [
+    gawk
+    hexdump
+    jq
+    pipewire
+    psmisc
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/out
+    install -Dm755 native/connector/pipewire-screen-audio-connector.sh $out/lib/connector/pipewire-screen-audio-connector.sh
+    install -Dm755 native/connector/virtmic.sh $out/lib/connector/virtmic.sh
+    install -Dm755 native/connector/connect-and-monitor.sh $out/lib/connector/connect-and-monitor.sh
+
+    # Firefox manifest
+    substituteInPlace native/native-messaging-hosts/firefox.json \
+      --replace /usr/lib/pipewire-screenaudio $out/lib
+    install -Dm644 native/native-messaging-hosts/firefox.json $out/lib/mozilla/native-messaging-hosts/com.icedborn.pipewirescreenaudioconnector.json
+  '';
+
+  meta = with lib; {
+    description = "The native application required by the Firefox extension Pipewire Screenaudio";
+    homepage = "https://github.com/IceDBorn/pipewire-screenaudio";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ icedborn ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0dc16d75b44c..8fd9985d9a9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32075,6 +32075,8 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
+  pipewire-screenaudio = callPackage ../applications/misc/pipewire-screenaudio { };
+
   pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
 
   pixelfed = callPackage ../servers/web-apps/pixelfed { };
