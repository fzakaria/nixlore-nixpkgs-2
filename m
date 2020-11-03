From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/37] meson: don't remove propagated-build-inputs
Date: Tue, 03 Nov 2020 11:05:39 +0000
Message-ID: <102613.patch.654c9fa92d68@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/654c9fa92d686e31be28e45eb6c011529ead9e3b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BuildPython* no longer propagates dependencies that way.
---
 pkgs/development/tools/build-managers/meson/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 32948adfb6c0..5b01895ac257 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -77,9 +77,6 @@ python3.pkgs.buildPythonApplication rec {
       mv ".$i-wrapped" "$i"
     done
     popd
-
-    # Do not propagate Python
-    rm $out/nix-support/propagated-build-inputs
   '';
 
   meta = with lib; {
