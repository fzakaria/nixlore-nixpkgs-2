From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add new build definition
Date: Sat, 11 Mar 2023 06:50:22 +0000
Message-ID: <220616.patch.dcce93bcfe4f@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616/commits/dcce93bcfe4fef7b626a5fc34cc2d20b29cf3b1a
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/nordvpn/build.nix | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/nordvpn/build.nix

diff --git a/pkgs/applications/networking/nordvpn/build.nix b/pkgs/applications/networking/nordvpn/build.nix
new file mode 100644
index 000000000000..22a337ab26a2
--- /dev/null
+++ b/pkgs/applications/networking/nordvpn/build.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, buildGoModule, pkg-config, libxml2, iptables, iproute2 }:
+
+buildGoModule rec {
+  pname = "nordvpn";
+  version = "3.16.8";
+  versionHash = "sha256-6gi9zEW3cfEWqavX5ZtVuAxhZQSEAGPY3WhByrPQ3Bw=";
+
+  proxyVendor = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxml2.dev
+    iptables
+    iproute2
+  ];
+
+  ldflags = [
+    "-X main.Version=${version}"
+    "-X main.Salt=${"abc123"}"
+    "-X main.Environment=${"prod"}"
+    "-X main.Hash=${versionHash}"
+  ];
+
+  CGO_CFLAGS = [ "-g" "-O2" "-D_FORTIFY_SOURCE=2" ];
+  CGO_LDFLAGS = [ "-Wl,-z,relro,-z,now" ];
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "nordvpn-linux";
+    rev = version;
+    sha256 = versionHash;
+  };
+
+  vendorHash = "sha256-/5n5iQtEqi6Y6enjd63D5MkZucHeXgzuv4Qpj8FWYIo=";
+
+  meta = with lib; {
+    description = "CLI client for NordVPN";
+    homepage = "https://nordvpn.com";
+    license = lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97565b772e6f..7a99eba3e5fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -544,6 +544,7 @@ with pkgs;
   expressvpn = callPackage ../applications/networking/expressvpn { };
 
   nordvpn = callPackage ../applications/networking/nordvpn { };
+  nordvpn-build = callPackage ../applications/networking/nordvpn/build.nix { };
 
   figma-agent = callPackage ../applications/graphics/figma-agent { };
 
