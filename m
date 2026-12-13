From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/83] glasgow: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:45 +0000
Message-ID: <601939.patch.e1f70ba5cc9d@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e1f70ba5cc9df0367b67d7f1d9c0ab97c7180734
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ibf46608c68a59f0f1d81c8cd64a19fb16a6a6964
---
 pkgs/by-name/gl/glasgow/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index cab963d98445..73a650a3c325 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -97,9 +97,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export PDM_BUILD_SCM_VERSION="${finalAttrs.pdmVersion}"
   '';
 
-  # installCheck tries to build_ext again
-  doInstallCheck = false;
-
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     cp $src/config/*.rules $out/etc/udev/rules.d
