From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] linux_6_3: fix hardened
Date: Thu, 29 Jun 2023 19:45:39 +0000
Message-ID: <240594.patch.b695fe07a8a1@nixpkgs.nixlore.dev>
In-Reply-To: <240594@nixpkgs.nixlore.dev>
References: <240594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240594/commits/b695fe07a8a178ae3c73e3d2905a91ca509eb9ac
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-6.3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-6.3.nix b/pkgs/os-specific/linux/kernel/linux-6.3.nix
index 9a5d1ad8e5c4..7fffbca6d2f0 100644
--- a/pkgs/os-specific/linux/kernel/linux-6.3.nix
+++ b/pkgs/os-specific/linux/kernel/linux-6.3.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildLinux, ... } @ args:
+{ lib, fetchurl, buildLinux, modDirVersionArg ? null, ... } @ args:
 
 with lib;
 
@@ -6,7 +6,7 @@ buildLinux (args // rec {
   version = "6.3.10";
 
   # modDirVersion needs to be x.y.z, will automatically add .0 if needed
-  modDirVersion = versions.pad 3 version;
+  modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
   extraMeta.branch = versions.majorMinor version;
