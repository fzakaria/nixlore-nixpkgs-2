From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tg_history_dumper: init at unstable-2022-06-29
Date: Mon, 07 Nov 2022 00:46:48 +0000
Message-ID: <199942.patch.4b7d50c3e37b@nixpkgs.nixlore.dev>
In-Reply-To: <199942@nixpkgs.nixlore.dev>
References: <199942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199942/commits/4b7d50c3e37ba9ca406cae2bb5e5d3240245e82a
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tg_history_dumper/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/tg_history_dumper/default.nix

diff --git a/pkgs/tools/misc/tg_history_dumper/default.nix b/pkgs/tools/misc/tg_history_dumper/default.nix
new file mode 100644
index 000000000000..4b830c3875e8
--- /dev/null
+++ b/pkgs/tools/misc/tg_history_dumper/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, fioctl }:
+
+buildGoModule rec {
+  pname = "tg_history_dumper";
+  version = "unstable-2022-06-29";
+
+  src = fetchFromGitHub {
+    owner = "3bl3gamer";
+    repo = "tg_history_dumper";
+    rev = "d5690ecf35b57fe4e5fcb977a984b4dc6b7c4ae0";
+    sha256 = "sha256-3hK+UpVVa6AEX0fmSS02OALViUhXeGRKopK3lGrMQ0E=";
+  };
+
+  vendorSha256 = "sha256-SncnWd+gkhgDP0qWGoOj04QLiWUEghhoUTx0eCXTyqI=";
+
+  patchPhase = ''
+    substituteInPlace main.go \
+      --replace "os.Executable()" "os.Getwd()"
+  '';
+
+  meta = with lib; {
+    description = "Exports messages and media from Telegram dialogs, groups and channels";
+    homepage = "https://github.com/3bl3gamer/tg_history_dumper";
+#    license = licenses.asl20;
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38791b7e4bfb..ced132dbc40d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25087,6 +25087,8 @@ with pkgs;
 
   tgt = callPackage ../tools/networking/tgt { };
 
+  tg_history_dumper = callPackage ../tools/misc/tg_history_dumper { };
+
   lkl = callPackage ../applications/virtualization/lkl { };
   lklWithFirewall = callPackage ../applications/virtualization/lkl { firewallSupport = true; };
 
