From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkexec: init at 0.2.0
Date: Wed, 14 Dec 2022 15:00:55 +0000
Message-ID: <206090.patch.2f73d770776e@nixpkgs.nixlore.dev>
In-Reply-To: <206090@nixpkgs.nixlore.dev>
References: <206090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206090/commits/2f73d770776ee9e67fa7650de89c4633a855f427
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/checkexec/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/checkexec/default.nix

diff --git a/pkgs/tools/misc/checkexec/default.nix b/pkgs/tools/misc/checkexec/default.nix
new file mode 100644
index 000000000000..88d08d3e9895
--- /dev/null
+++ b/pkgs/tools/misc/checkexec/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  owner = "kurtbuilds";
+  pname = "checkexec";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = owner;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-osLtyVXR4rASwRJmbu6jD8o3h12l/Ty4O8/XTl5UzB4=";
+  };
+
+  cargoHash = "sha256-ivNhvd+Diq54tmJfveJoW8F/YN294/zRCbsQPwpufak=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  meta = with lib; {
+    description =
+      "checkexec is a tool to conditionally execute commands only when files in a dependency list have been updated";
+    homepage = "https://github.com/kurtbuilds/checkexec";
+    license = with licenses; [ mit ];
+    maintainers = [ maintainers.jceb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f323a3ed1a9b..41ac6cf5fdd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -376,6 +376,8 @@ with pkgs;
 
   cewl = callPackage ../tools/security/cewl { };
 
+  checkexec = callPackage ../tools/misc/checkexec { };
+
   checkov = callPackage ../development/tools/analysis/checkov {};
 
   chrysalis = callPackage ../applications/misc/chrysalis { };
