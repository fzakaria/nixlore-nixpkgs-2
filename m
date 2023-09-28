From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] release-python.nix: add nixos-render-docs to tested set
Date: Thu, 28 Sep 2023 07:57:58 +0000
Message-ID: <257792.patch.73fd4ebd2f59@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792/commits/73fd4ebd2f59dd3beb7c04a249053b4fbdb02efd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 75e0b2def622..33080d5620f0 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -35,7 +35,8 @@ let
       name = "python-tested";
       meta.description = "Release-critical packages from the python package sets";
       constituents = [
-        jobs.remarshal.x86_64-linux                     # Used in pkgs.formats helper
+        jobs.nixos-render-docs.x86_64-linux              # Used in nixos manual
+        jobs.remarshal.x86_64-linux                      # Used in pkgs.formats helper
         jobs.python311Packages.buildcatrust.x86_64-linux # Used in pkgs.cacert
         jobs.python311Packages.colorama.x86_64-linux     # Used in nixos test-driver
         jobs.python311Packages.ptpython.x86_64-linux     # Used in nixos test-driver
