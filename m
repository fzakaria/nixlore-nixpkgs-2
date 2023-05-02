From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fastnetmon-advanced: add install checks
Date: Tue, 02 May 2023 11:18:00 +0000
Message-ID: <229463.patch.ced9aae94ce7@nixpkgs.nixlore.dev>
In-Reply-To: <229463@nixpkgs.nixlore.dev>
References: <229463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229463/commits/ced9aae94ce73aa2a46bb8dbc74bfed9215b0422
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fastnetmon-advanced/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/fastnetmon-advanced/default.nix b/pkgs/servers/fastnetmon-advanced/default.nix
index 461289266679..53c1ef11e25c 100644
--- a/pkgs/servers/fastnetmon-advanced/default.nix
+++ b/pkgs/servers/fastnetmon-advanced/default.nix
@@ -43,6 +43,13 @@ stdenv.mkDerivation rec {
     addAutoPatchelfSearchPath $out/libexec/fastnetmon/libraries
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    set +o pipefail
+    $out/bin/fastnetmon 2>&1 | grep "Can't open log file"
+    $out/bin/fcli 2>&1 | grep "Please run this tool with root rights"
+  '';
+
   meta = with lib; {
     description = "A high performance DDoS detector / sensor - commercial edition";
     homepage = "https://fastnetmon.com";
