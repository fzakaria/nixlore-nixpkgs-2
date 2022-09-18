From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/tests/grafana: remove superfluous `args@`
Date: Sun, 18 Sep 2022 09:55:21 +0000
Message-ID: <191768.patch.dfdff2b94669@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768/commits/dfdff2b94669bdb1bb4257b2bfa09e3ebe9e25a3
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/grafana/basic.nix             | 6 ++----
 nixos/tests/grafana/provision/default.nix | 6 ++----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
index 2c0e2c2a57fc..f91d649540e6 100644
--- a/nixos/tests/grafana/basic.nix
+++ b/nixos/tests/grafana/basic.nix
@@ -1,6 +1,4 @@
-args@{ pkgs, ... }:
-
-(import ../make-test-python.nix ({ lib, pkgs, ... }:
+import ../make-test-python.nix ({ lib, pkgs, ... }:
 
 let
   inherit (lib) mkMerge nameValuePair maintainers;
@@ -108,4 +106,4 @@ in {
         )
         mysql.shutdown()
   '';
-})) args
+})
diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
index b2b00002347e..331de35ed7fa 100644
--- a/nixos/tests/grafana/provision/default.nix
+++ b/nixos/tests/grafana/provision/default.nix
@@ -1,6 +1,4 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
+import ../../make-test-python.nix ({ lib, pkgs, ... }:
 
 let
   inherit (lib) mkMerge nameValuePair maintainers;
@@ -222,4 +220,4 @@ in {
                 "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
             )
   '';
-})) args
+})
