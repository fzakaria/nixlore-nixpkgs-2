From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] quartus-prime-lite: workaround buildFHSEnv regression on release-23.05
Date: Fri, 13 Oct 2023 15:22:36 +0000
Message-ID: <260906.patch.88079ce1b646@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906/commits/88079ce1b646f899c511dc48b13d5926a6628e61
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...by disabling security features. nixpkgs master branch has fixed
this with commit c945723356c17f0570217dedefac645721d6fb70
("buildFHSEnv: disable security features by default") instead.

Without this change the quartus GUI is all blank / white since switching
from the old FHS chroot implementation to the new bubblewrap one.
---
 pkgs/applications/editors/quartus-prime/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d68925e752f4..71333bb80150 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -17,6 +17,16 @@ let
 in buildFHSEnv rec {
   name = "quartus-prime-lite"; # wrapped
 
+  # Only needed on release-23.05 branch; master has commit
+  # c945723356c17f0570217dedefac645721d6fb70
+  # ("buildFHSEnv: disable security features by default") instead.
+  unshareUser = false;
+  unshareIpc = false;
+  unsharePid = false;
+  unshareNet = false;
+  unshareUts = false;
+  unshareCgroup = false;
+
   targetPkgs = pkgs: with pkgs; [
     (runCommand "ld-lsb-compat" {} ''
       mkdir -p "$out/lib"
