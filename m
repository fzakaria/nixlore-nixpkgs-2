From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.spark: give worker node 2G of memory
Date: Sat, 08 Oct 2022 10:57:02 +0000
Message-ID: <195070.patch.68138bfb280d@nixpkgs.nixlore.dev>
In-Reply-To: <195070@nixpkgs.nixlore.dev>
References: <195070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195070/commits/68138bfb280de7ad1ec99b8e54fcbc58cea453b6
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test currently failing due to OOM
---
 nixos/tests/spark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/spark/default.nix b/nixos/tests/spark/default.nix
index 025c5a5222e7..462f0d23a403 100644
--- a/nixos/tests/spark/default.nix
+++ b/nixos/tests/spark/default.nix
@@ -7,6 +7,7 @@ import ../make-test-python.nix ({...}: {
         enable = true;
         master = "master:7077";
       };
+      virtualisation.memorySize = 2048;
     };
     master = { config, pkgs, ... }: {
       services.spark.master = {
