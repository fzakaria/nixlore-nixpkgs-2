From: "ercao" <vip@ercao.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figma-agent: init at 0.2.7
Date: Sun, 09 Apr 2023 12:56:12 +0000
Message-ID: <225419.patch.a3fecefff9aa@nixpkgs.nixlore.dev>
In-Reply-To: <225419@nixpkgs.nixlore.dev>
References: <225419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225419/commits/a3fecefff9aa2f6da75861f2f7aabe52692d7389
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ercao <vip@ercao.cn>
---
 .../graphics/figma-agent/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/graphics/figma-agent/default.nix

diff --git a/pkgs/applications/graphics/figma-agent/default.nix b/pkgs/applications/graphics/figma-agent/default.nix
new file mode 100644
index 000000000000..0b189419a662
--- /dev/null
+++ b/pkgs/applications/graphics/figma-agent/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, fontconfig
+, freetype
+, libclang
+}:
+let
+  inherit (rustPlatform) buildRustPackage bindgenHook;
+
+  version = "0.2.7";
+in
+buildRustPackage {
+  pname = "figma-agent";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "neetly";
+    repo = "figma-agent-linux";
+    rev = version;
+    sha256 = "sha256-Cq1hWNwJLBY9Bb41WFJxnr9fcygFZ8eNsn5cPXmGTyw=";
+  };
+
+  cargoSha256 = "sha256-Gc94Uk/Ikxjnb541flQL7AeblgU/yS6zQ/187ZGRYco=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    bindgenHook
+  ];
+
+  LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/neetly/figma-agent-linux";
+    description = "Figma Agent for Linux (a.k.a. Font Helper)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ercao ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c475a781e22d..6e08078f2979 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -542,6 +542,8 @@ with pkgs;
 
   expressvpn = callPackage ../applications/networking/expressvpn { };
 
+  figma-agent = callPackage ../applications/graphics/figma-agent { };
+
   figma-linux = callPackage ../applications/graphics/figma-linux { };
 
   firefly-desktop = callPackage ../applications/misc/firefly-desktop { };
