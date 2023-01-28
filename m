From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: schedule as big-parallel on Hydra
Date: Sat, 28 Jan 2023 07:30:26 +0000
Message-ID: <213097.patch.387102411d8f@nixpkgs.nixlore.dev>
In-Reply-To: <213097@nixpkgs.nixlore.dev>
References: <213097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213097/commits/387102411d8fab50e2dc11963884bca9f3649644
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 9503adb666001 the tests can take many hours or even time out:
https://hydra.nixos.org/job/nixpkgs/staging-next/python310Packages.scipy.x86_64-linux#tabs-charts
That's because without big-parallel we use --cores 2;
I just hope that with big-parallel it won't be exploding
like described around the 9503adb666001 commit.

(cherry picked from commit 020eb79d627550160864631e869c48ad67ecbe02)
---
 pkgs/development/python-modules/scipy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 457a9c622a12..9091563bb4e8 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -75,6 +75,8 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  requiredSystemFeatures = [ "big-parallel" ]; # the tests need lots of CPU time
+
   passthru = {
     blas = numpy.blas;
   };
