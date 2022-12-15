From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluentd: Link NixOS test
Date: Thu, 15 Dec 2022 13:57:30 +0000
Message-ID: <206252.patch.2e15ff35630f@nixpkgs.nixlore.dev>
In-Reply-To: <206252@nixpkgs.nixlore.dev>
References: <206252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206252/commits/2e15ff35630f5a27c8044dab8eadad6bcf3f34fe
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fluentd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fluentd/default.nix b/pkgs/tools/misc/fluentd/default.nix
index 82ea02aae680..18752acb98d4 100644
--- a/pkgs/tools/misc/fluentd/default.nix
+++ b/pkgs/tools/misc/fluentd/default.nix
@@ -1,4 +1,4 @@
-{ lib, bundlerEnv, ruby, bundlerUpdateScript }:
+{ lib, bundlerEnv, ruby, bundlerUpdateScript, nixosTests }:
 
 bundlerEnv {
   inherit ruby;
@@ -7,6 +7,7 @@ bundlerEnv {
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "fluentd";
+  passthru.tests.fluentd = nixosTests.fluentd;
 
   meta = with lib; {
     description = "A data collector";
