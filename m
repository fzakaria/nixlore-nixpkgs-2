From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/83] android-tv-remote: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:31 +0000
Message-ID: <601939.patch.bca371c41135@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/bca371c41135dd766cee0d5f2df94805038f478a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Idc95c3f464d2dce092e81caa514e1aec6a6a6964
---
 pkgs/by-name/an/android-tv-remote/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
index e6015efccc86..1f9959091e8a 100644
--- a/pkgs/by-name/an/android-tv-remote/package.nix
+++ b/pkgs/by-name/an/android-tv-remote/package.nix
@@ -71,7 +71,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     install -Dm644 ${finalAttrs.scrcpy-server} $out/share/scrcpy/scrcpy-server
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/tv-remote --help > /dev/null
