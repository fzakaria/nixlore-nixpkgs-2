From: "melvyn2" <melvyn2@brcok.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakeonlan: Patch and run perl tests
Date: Fri, 15 Jul 2022 18:57:21 +0000
Message-ID: <181623.patch.35d79c7666dd@nixpkgs.nixlore.dev>
In-Reply-To: <181623@nixpkgs.nixlore.dev>
References: <181623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181623/commits/35d79c7666dd879eddd95a3a33e99223ee901081
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pod_spell` test needed to be patched out, as it isn't relevant to packaging and is missing a dependency to run.
Removing it allows the rest of the tests to be ran for this package.
---
 pkgs/tools/networking/wakeonlan/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
index 3fcae6ee2de2..1a50f09d51c3 100644
--- a/pkgs/tools/networking/wakeonlan/default.nix
+++ b/pkgs/tools/networking/wakeonlan/default.nix
@@ -14,8 +14,12 @@ perlPackages.buildPerlPackage rec {
   outputs = [ "out" ];
 
   nativeBuildInputs = [ installShellFiles ];
-  # checkInputs = [ perl534Packages.TestPerlCritic perl534Packages.TestPod perl534Packages.TestPodCoverage ];
-  doCheck = false;  # Missing package for https://github.com/genio/test-spelling to run tests
+
+  checkInputs = [ perlPackages.TestPerlCritic perlPackages.TestPod perlPackages.TestPodCoverage ];
+  # Linting and formatting checks are of no interest for us.
+  preCheck = ''
+    rm -f t/93_pod_spell.t
+  '';
 
   installPhase = ''
     install -Dt $out/bin wakeonlan
