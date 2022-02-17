From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: init at 1.3.13
Date: Thu, 17 Feb 2022 16:51:54 +0000
Message-ID: <160485.patch.6c1c0c25d927@nixpkgs.nixlore.dev>
In-Reply-To: <160485@nixpkgs.nixlore.dev>
References: <160485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160485/commits/6c1c0c25d92734c2bd376283863430a533b05a0f
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

distrobox: init at 1.3.13

distrobox: init at 1.3.13
---
 pkgs/development/distrobox/default.nix | 46 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/distrobox/default.nix

diff --git a/pkgs/development/distrobox/default.nix b/pkgs/development/distrobox/default.nix
new file mode 100644
index 000000000000..8ef016b78b53
--- /dev/null
+++ b/pkgs/development/distrobox/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, makeWrapper
+, podman
+}:
+let
+  runtimePaths = [
+    podman
+  ];
+in
+
+stdenv.mkDerivation rec {
+  pname = "distrobox";
+  version = "1.2.13";
+
+  src = fetchFromGitHub {
+    owner = "89luca89";
+    repo = "distrobox";
+    rev = version;
+    sha256 = "sha256-3u3lsa/BBLOq28ddYaXKUsKjunndW0s9fxWh6DTM9RA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t "$out/bin" distrobox distrobox-rm distrobox-list distrobox-init distrobox-export distrobox-enter distrobox-create
+
+    for f in  distrobox distrobox-rm distrobox-list distrobox-init distrobox-export distrobox-enter distrobox-create; do
+      wrapProgram $out/bin/$f \
+        --prefix PATH : "${lib.makeBinPath runtimePaths}"
+    done
+
+    runHook postInstall
+  '';
+  meta = with lib; {
+    description = "Use any linux distribution inside your terminal. Enable both backward and forward compatibility with software and freedom to use whatever distribution you’re more comfortable with.";
+    homepage = "https://distrobox.privatedns.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ fedx-sudo ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f04221ee894..28d9aa4eebb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -174,6 +174,8 @@ with pkgs;
 
   quickemu = callPackage ../development/quickemu { };
 
+  distrobox = callPackage ../development/distrobox { };
+
   aether = callPackage ../applications/networking/aether { };
 
   alda = callPackage ../development/interpreters/alda { };
