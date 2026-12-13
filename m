From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/83] waagent: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:13 +0000
Message-ID: <601939.patch.e886a3c0470e@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e886a3c0470ec9620e264a0f03118ab5fdac1be4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I2f2aaa8456fb0acf679dfe7c58848b656a6a6964
---
 pkgs/by-name/wa/waagent/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 90e97552a005..dcdb525f32be 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -34,8 +34,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     udevCheckHook
   ];
 
-  doInstallCheck = true;
-
   # Replace tools used in udev rules with their full path and ensure they are present.
   postPatch = ''
     substituteInPlace config/66-azure-storage.rules \
