From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ego: init at 1.1.7
Date: Mon, 07 Aug 2023 12:42:00 +0000
Message-ID: <247736.patch.06f8ee14c540@nixpkgs.nixlore.dev>
In-Reply-To: <247736@nixpkgs.nixlore.dev>
References: <247736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247736/commits/06f8ee14c540c9395596f9c41ff3e04b653a0450
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ego/default.nix | 42 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/misc/ego/default.nix

diff --git a/pkgs/tools/misc/ego/default.nix b/pkgs/tools/misc/ego/default.nix
new file mode 100644
index 000000000000..67a71a196bd7
--- /dev/null
+++ b/pkgs/tools/misc/ego/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, makeBinaryWrapper
+, acl
+, xorg
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ego";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "intgr";
+    repo = "ego";
+    rev = version;
+    hash = "sha256-613RM7Ldye0wHAH3VMhzhyT5WVTybph3gS/WNMrsgGI=";
+  };
+
+  buildInputs = [ acl ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  cargoHash = "sha256-3leKejQ8kxamjwQPH1vg2I1CYc3r8k3pYfTWpOkqq8I=";
+
+  # requires access to /root
+  checkFlags = [
+    "--skip tests::test_check_user_homedir"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ego --prefix PATH : ${lib.makeBinPath [ xorg.xhost ]}
+  '';
+
+  meta = {
+    description = "Run Linux desktop applications under a different local user";
+    homepage = "https://github.com/intgr/ego";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    mainProgram = "ego";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3f69dc95745..26fc3d5b44a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5025,6 +5025,8 @@ with pkgs;
 
   egglog = callPackage ../applications/science/logic/egglog { };
 
+  ego = callPackage ../tools/misc/ego { };
+
   ekam = callPackage ../development/tools/build-managers/ekam { };
 
   eksctl = callPackage ../tools/admin/eksctl { };
