From: "Jan van den Berg" <koozz@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: init at 0.20.0
Date: Fri, 11 Feb 2022 13:53:45 +0000
Message-ID: <159243.patch.409bd076eef1@nixpkgs.nixlore.dev>
In-Reply-To: <159243@nixpkgs.nixlore.dev>
References: <159243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159243/commits/409bd076eef14471f77a5079e1bcecaf27a754f9
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jan van den Berg <koozz@linux.com>
---
 pkgs/development/tools/updatecli/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/updatecli/default.nix

diff --git a/pkgs/development/tools/updatecli/default.nix b/pkgs/development/tools/updatecli/default.nix
new file mode 100644
index 000000000000..a30c43152c1b
--- /dev/null
+++ b/pkgs/development/tools/updatecli/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "updatecli";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "updatecli";
+    repo = "updatecli";
+    rev = "v${version}";
+    sha256 = "sha256-NdjGwrR4ZNdT/h0TPf/PZL12SJhWHvfzDNd1pyh+dtM=";
+  };
+
+  vendorSha256 = "sha256-e2HHoH6uSPmuELimXwlvDBwffj1mzAIj1kJ/27QNgXc=";
+
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    for shell in bash fish zsh; do
+      $out/bin/updatecli completion $shell > updatecli.$shell
+      installShellCompletion updatecli.$shell
+    done
+  '';
+
+  meta = with lib; {
+    description =
+      "Automatically open a PR on your GitOps repository when a third party service publishes an update";
+    homepage = "https://updatecli.io/";
+    license = [ licenses.mit ];
+    maintainers = [ maintainers.koozz ];
+    mainProgram = "updatecli";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 314e0bde464e..d270b160fdea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33883,6 +33883,8 @@ with pkgs;
 
   unityhub = callPackage ../development/tools/unityhub { };
 
+  updatecli = callPackage ../development/tools/updatecli { };
+
   urbit = callPackage ../misc/urbit { };
 
   usb-reset = callPackage ../applications/misc/usb-reset { };
