From: "Daniel Gollings" <daniel@sephia.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-twirpy: init at 0.07
Date: Fri, 28 Oct 2022 11:58:30 +0000
Message-ID: <198268.patch.f190726a7c6e@nixpkgs.nixlore.dev>
In-Reply-To: <198268@nixpkgs.nixlore.dev>
References: <198268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198268/commits/f190726a7c6e12a192050abb9492111a284c93d0
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/protoc-gen-twirpy/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/protoc-gen-twirpy/default.nix

diff --git a/pkgs/development/tools/protoc-gen-twirpy/default.nix b/pkgs/development/tools/protoc-gen-twirpy/default.nix
new file mode 100644
index 000000000000..694ad234ed9e
--- /dev/null
+++ b/pkgs/development/tools/protoc-gen-twirpy/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "protoc-gen-twirpy";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "verloop";
+    repo = "twirpy";
+    rev = version;
+    hash = "sha256-nhhWS7qePi5DxGirs3s9WCaiFcnDxnnSHWIfxjJQyck=";
+  };
+
+  vendorHash = "sha256-GLEzOSsa3sbjnHAPilvCDIw/Ba5KXWH0jtcFmI9gKlQ=";
+
+  sourceRoot = "${src.name}/protoc-gen-twirpy";
+
+  meta = with lib; {
+    description =
+      "Python implementation of Twirp RPC framework (supports Twirp Wire Protocol v7)";
+    homepage = "https://github.com/verloop/twirpy";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ dgollings ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7f0aea87660..08cee0454b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -745,6 +745,8 @@ with pkgs;
 
   protoc-gen-twirp_typescript = callPackage ../development/tools/protoc-gen-twirp_typescript { };
 
+  protoc-gen-twirpy = callPackage ../development/tools/protoc-gen-twirpy { };
+
   protoc-gen-validate = callPackage ../development/tools/protoc-gen-validate { };
 
   protolint = callPackage ../development/tools/protolint { };
