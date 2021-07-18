From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] volta: init at 1.0.4
Date: Sun, 18 Jul 2021 13:41:20 +0000
Message-ID: <130552.patch.c602f3fbe004@nixpkgs.nixlore.dev>
In-Reply-To: <130552@nixpkgs.nixlore.dev>
References: <130552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130552/commits/c602f3fbe0040bba83b78e70aeea82a55401bd1d
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/volta/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/volta/default.nix

diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
new file mode 100644
index 000000000000..596af20baf55
--- /dev/null
+++ b/pkgs/development/tools/volta/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, rustPlatform, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "volta";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "volta-cli";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-24Rc1+zbBli+G3Pe5+fdZTsYShSRKZlhbQLUlw24l7U=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  cargoSha256 = "sha256-/TU1hldQ5ruiD4iPJMppllONDFlOlJFBhtkOmcoQiFY=";
+
+  postInstall = ''
+    installShellCompletion --cmd volta \
+      --bash <($out/bin/volta completions bash) \
+      --fish <($out/bin/volta completions fish) \
+      --zsh <($out/bin/volta completions zsh)
+  '';
+
+  meta = with lib; {
+    description = "JavaScript toolchain manager for reproducible environments";
+    homepage = "https://volta.sh/";
+    license = lib.licenses.bsd2;
+    maintainers = with maintainers; [ kidonng ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 174927ce3af4..23fca4237cc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9725,6 +9725,8 @@ in
 
   void = callPackage ../tools/misc/void { };
 
+  volta = callPackage ../development/tools/volta/default.nix { };
+
   volume_key = callPackage ../development/libraries/volume-key { };
 
   vorbisgain = callPackage ../tools/misc/vorbisgain { };
