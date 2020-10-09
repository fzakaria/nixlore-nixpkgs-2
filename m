From: "GTrunSec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apache-kafka: replace ParNew to G1 YoungGeneration
Date: Fri, 09 Oct 2020 23:05:04 +0000
Message-ID: <100115.patch.34b198cfca1b@nixpkgs.nixlore.dev>
In-Reply-To: <100115@nixpkgs.nixlore.dev>
References: <100115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100115/commits/34b198cfca1b33fe879a208c7fbe47c7db31da87
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/apache-kafka.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
index f3a650a260f1..919b86e385d8 100644
--- a/nixos/modules/services/misc/apache-kafka.nix
+++ b/nixos/modules/services/misc/apache-kafka.nix
@@ -95,7 +95,7 @@ in {
         "-Xmx1G"
         "-Xms1G"
         "-XX:+UseCompressedOops"
-        "-XX:+UseParNewGC"
+        "-XX:+UseG1GC"
         "-XX:+UseConcMarkSweepGC"
         "-XX:+CMSClassUnloadingEnabled"
         "-XX:+CMSScavengeBeforeRemark"
