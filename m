From: "Dave Nicponski" <dave.nicponski@robinhood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl - make output derivation overridable
Date: Thu, 03 Feb 2022 18:32:06 +0000
Message-ID: <158018.patch.a80ea2e25713@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018/commits/a80ea2e25713596363dfea3e63a68f734b6217a1
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 266a2c92a542..75663d802b59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -643,6 +643,20 @@ with pkgs;
       });
     };
 
+  /* If you want convenient syntax to override the derivation produced by `fetchurl`, for instance
+     to override just the hash of a `src` whose `url` is computed, you can replace the `fetchurl`
+     dependency of the outer package derivation with this one.
+
+     Example:
+     tk869 = (pkgs.tk-8_6.override {
+       fetchurl = fetchurlOverridableOutput;
+       tcl = tcl869; # Something overriding `tcl-8_6 to an older version
+     }).overrideAttrs (self: rec {
+       src = self.src.override { sha256 = "1d7bfkxpacy33w5nahf73lkwxqpff44w1jplg7i2gmwgiaawvjwg"; };
+     });
+  */
+  fetchurlOverridableOutput = args: (makeOverridable fetchurl args);
+
   fetchRepoProject = callPackage ../build-support/fetchrepoproject { };
 
   fetchipfs = import ../build-support/fetchipfs {
