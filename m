From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmove: init at 1.2
Date: Tue, 02 May 2023 10:37:52 +0000
Message-ID: <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
In-Reply-To: <229453@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453/commits/9839666856f35098cb4dab60a44069dfd37019f1
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/proxmove/default.nix | 42 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/admin/proxmove/default.nix

diff --git a/pkgs/tools/admin/proxmove/default.nix b/pkgs/tools/admin/proxmove/default.nix
new file mode 100644
index 000000000000..6f20e5fe603f
--- /dev/null
+++ b/pkgs/tools/admin/proxmove/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "proxmove";
+  version = "1.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ossobv";
+    repo = "proxmove";
+    rev = "v${version}";
+    hash = "sha256-8xzsmQsogoMrdpf8+mVZRWPGQt9BO0dBT0aKt7ygUe4=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    proxmoxer
+  ];
+
+  preBuild = ''
+    rm -R assets
+    rm -R artwork
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    $out/bin/${pname} --version
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "The Proxmox VM migrator: migrates VMs between different Proxmox VE clusters";
+    homepage = "https://github.com/ossobv/proxmove";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 962af829b632..3ba0a9dba0ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18797,6 +18797,8 @@ with pkgs;
 
   procodile = callPackage ../tools/system/procodile { };
 
+  proxmove = callPackage ../tools/admin/proxmove { };
+
   pry = callPackage ../development/tools/pry { };
 
   pup = callPackage ../development/tools/pup { };
