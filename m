From: "mwdomino" <mdominey@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Init bloomrpc at 1.5.3
Date: Thu, 14 Apr 2022 18:09:15 +0000
Message-ID: <168669.patch.dfcbcfa7fc53@nixpkgs.nixlore.dev>
In-Reply-To: <168669@nixpkgs.nixlore.dev>
References: <168669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168669/commits/dfcbcfa7fc5393663446fbdc6e5db56d07f3eab1
X-GitHub-Login: mwdomino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bloomrpc/default.nix | 49 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 +-
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/bloomrpc/default.nix

diff --git a/pkgs/tools/networking/bloomrpc/default.nix b/pkgs/tools/networking/bloomrpc/default.nix
new file mode 100644
index 000000000000..829b31bb2907
--- /dev/null
+++ b/pkgs/tools/networking/bloomrpc/default.nix
@@ -0,0 +1,49 @@
+with import <nixpkgs>{};
+
+let
+  version = "1.5.3";
+  pname = "bloomrpc";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/bloomrpc/bloomrpc/releases/download/1.5.3/BloomRPC-${version}.AppImage";
+    sha256 = "9fba03507d78342b9eb045bed256864bb5bfa1247d3374dd396d66b996fa5f2b";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+
+in appimageTools.wrapType2 rec {
+  inherit name src;
+
+  profile = ''
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  extraPkgs = pkgs: with pkgs; [
+    gsettings-desktop-schemas
+  ];
+
+  extraInstallCommands = ''
+    mv $out/bin/{${name},${pname}}
+    install -m 444 -D ${appimageContents}/bloomrpc.desktop $out/share/applications/bloomrpc.desktop
+    install -m 444 -D ${appimageContents}/bloomrpc.png $out/share/icons/hicolor/512x512/apps/bloomrpc.png
+    substituteInPlace $out/share/applications/bloomrpc.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "The missing GUI Client for GRPC services.";
+    longDescription = ''
+      Inspired by Postman and GraphQL Playground
+      BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.
+
+      Install the client, select your protobuf files and start making requests!
+      No extra steps or configuration needed.'';
+    homepage = "https://github.com/bloomrpc/bloomrpc";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mwdomino ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f232122938e6..a2cab1be0fd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35008,4 +35008,5 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
-}
+
+  bloomrpc = callPackage ../tools/networking/bloomrpc { };
