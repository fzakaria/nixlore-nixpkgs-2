From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] apt-offline: fix pythonImportsCheck usage
Date: Sun, 26 Feb 2023 05:42:45 +0000
Message-ID: <218388.patch.9cae03dbcdb0@nixpkgs.nixlore.dev>
In-Reply-To: <218388@nixpkgs.nixlore.dev>
References: <218388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218388/commits/9cae03dbcdb0ce6fb5bb904d25caf578ab3b4b41
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/apt-offline/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
index 4a4929444784..585033068d17 100644
--- a/pkgs/tools/misc/apt-offline/default.nix
+++ b/pkgs/tools/misc/apt-offline/default.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = false;
 
-  pythonimportsCheck = [ "apt-offline" ];
+  pythonImportsCheck = [ "apt_offline_core" ];
 
   passthru.updateScript = nix-update-script { };
 
