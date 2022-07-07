From: "Martin Hardselius" <martin@hardselius.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] jsonnet-language-server: init at 0.7.2
Date: Thu, 07 Jul 2022 05:22:03 +0000
Message-ID: <180424.patch.9dc9efefc458@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/9dc9efefc458309fceab286c5a2fae8dd0f65372
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/jsonnet-language-server/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/jsonnet-language-server/default.nix

diff --git a/pkgs/development/tools/jsonnet-language-server/default.nix b/pkgs/development/tools/jsonnet-language-server/default.nix
new file mode 100644
index 000000000000..1bd82f850199
--- /dev/null
+++ b/pkgs/development/tools/jsonnet-language-server/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "jsonnet-language-server";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "jsonnet-language-server";
+    rev = "v${version}";
+    sha256 = "sha256-hI8eGfHC7la52nImg6BaBxdl9oD/J9q3F3+xbsHrn30=";
+  };
+
+  vendorSha256 = "sha256-UEQogVVlTVnSRSHH2koyYaR9l50Rn3075opieK5Fu7I=";
+
+  ldflags = [
+    "-s -w -X 'main.version=${version}'"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/grafana/jsonnet-language-server";
+    description = "Language Server Protocol server for Jsonnet";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ hardselius ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 708572206a04..35233b688d8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18055,6 +18055,8 @@ with pkgs;
 
   jsonnet-bundler = callPackage ../development/tools/jsonnet-bundler { };
 
+  jsonnet-language-server = callPackage ../development/tools/jsonnet-language-server { };
+
   jrsonnet = callPackage ../development/compilers/jrsonnet { };
 
   go-jsonnet = callPackage ../development/compilers/go-jsonnet { };
