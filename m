From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] unbreak freebsd13
Date: Tue, 12 Sep 2023 18:29:06 +0000
Message-ID: <254801.patch.00a6e66d002e@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/00a6e66d002ef97143a5c5e32caf590998d5005e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/tsort.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index 1d9fa0a1e1c3..e1eec0502638 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -1,14 +1,15 @@
-{ mkDerivation, buildPackages, buildFreebsd, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, ... }:
 mkDerivation {
   path = "usr.bin/tsort";
   extraPaths = ["sys/conf/newvers.sh" "sys/sys/param.h"];  # TODO this was added to fix a error which appeared but may be spurious
   makeFlags = [
     "STRIP=-s" # flag to install, not command
+  ] ++ lib.optionals (hostVersion == "freebsd14") [
     "TESTSDIR=${builtins.placeholder "test"}"
   ];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
     buildFreebsd.makeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
   ];
-  outputs = [ "out" "test" ];
+  outputs = [ "out" ] ++ lib.optionals (hostVersion == "frebsd14") [ "test" ];
 }
