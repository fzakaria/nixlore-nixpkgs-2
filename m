From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.packages.linux_stable: init as reference
Date: Thu, 11 May 2023 12:58:58 +0000
Message-ID: <231285.patch.8765257fefcd@nixpkgs.nixlore.dev>
In-Reply-To: <231285@nixpkgs.nixlore.dev>
References: <231285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231285/commits/8765257fefcdf5b457308a2c34b40ae0a442f31e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or call it an alias, although that has the wrong connotation,
from aliases.nix. This alias is not deprecated.
---
 pkgs/top-level/linux-kernels.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 52245dc38e81..f17013ef3464 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -604,6 +604,8 @@ in {
     linux_testing = packagesFor kernels.linux_testing;
     linux_testing_bcachefs = recurseIntoAttrs (packagesFor kernels.linux_testing_bcachefs);
 
+    linux_latest = packagesFor packageAliases.linux_latest.kernel;
+
     linux_hardened = recurseIntoAttrs (hardenedPackagesFor packageAliases.linux_default.kernel { });
 
     linux_4_14_hardened = recurseIntoAttrs (hardenedPackagesFor kernels.linux_4_14 {
