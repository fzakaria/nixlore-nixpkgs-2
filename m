From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-next: add usage description
Date: Sat, 26 Sep 2020 14:10:49 +0000
Message-ID: <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
In-Reply-To: <98865@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865/commits/67031d3c9f74af53ca06a7369325298869209a38
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d48020c252b..1d063e468bd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19306,6 +19306,25 @@ in
 
   # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
   linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
+
+  # linuxPackages_next - as well as linux_next itself - takes a set with 2 required and 2 optional key-value pairs as an argument:
+  #   1. date: REQUIRED - The daily tarball of the kernel sources you would like to use.
+  #   2. sha256: REQUIRED - You don't have to know this before starting. When left undefined, it will fail and promt the hash to use.
+  #   3. extraMeta.branch: OPTIONAL - If linux_testing is too far behind upstream, you may need to set this manually.
+  #   4. extraMeta.rc: OPTIONAL - If linux_testing is too far behind upstream, you may need to set this manually.
+  #
+  # In general, the error message of a failed kernel build will tell you what the optional arguments should be. In the example below
+  # the error was:
+  #   Error: modDirVersion 5.11.0-rc5-next-20210118 specified in the Nix expression is wrong, it should be: 5.11.0-rc3-next-20210118
+  #
+  # Usage:
+  #
+  # boot.kernelPackages = pkgs.linuxPackages_next {
+  #   date = "20210118"                                               # required
+  #   sha256 = "1nqlpqnqkx263yrrvy2xyyx9yr3s0nap3vrf4lfzz7saav2jmf9r" # required
+  #   extraMeta.branch = "5.11"                                       # optional, if linux_testing is too far off.
+  #   extraMeta.branch = "rc3"                                        # optional, if linux_testing is too far off.
+  # }
   linuxPackages_next = args: linuxPackagesFor (pkgs.linux_next args);
 
   linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true }:
