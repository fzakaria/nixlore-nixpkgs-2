From: "Michal Pisanko" <michal.pisanko@qantashotels.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leiningen: 2.9.1 -> 2.9.4
Date: Mon, 23 Nov 2020 01:51:02 +0000
Message-ID: <104646.patch.322bd748b995@nixpkgs.nixlore.dev>
In-Reply-To: <104646@nixpkgs.nixlore.dev>
References: <104646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104646/commits/322bd748b995f30053862b361e6a856133dbb814
X-GitHub-Login: mpisanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

current version: 2.9.1
desired version: 2.9.4
---
 .../tools/build-managers/leiningen/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
index 713f499ce2b2..47a87e01fca2 100644
--- a/pkgs/development/tools/build-managers/leiningen/default.nix
+++ b/pkgs/development/tools/build-managers/leiningen/default.nix
@@ -3,17 +3,19 @@
 
 stdenv.mkDerivation rec {
   pname = "leiningen";
-  version = "2.9.1";
+  version = "2.9.4";
 
+  # This is necessary due to typo in the lein-pkg tagged with 2.9.4
+  lein-pkg-version = "7677dabea40a2d17a42a718ca8c7e450b09e153c";
   src = fetchurl {
-    url = "https://raw.github.com/technomancy/leiningen/${version}/bin/lein-pkg";
-    sha256 = "1h0gpzpr7xk6hvmrrq41bcp2k9aai348baf8ad9bxvci01n4zb12";
+    url = "https://raw.github.com/technomancy/leiningen/${lein-pkg-version}/bin/lein-pkg";
+    sha256 = "0qbxwfj2g75bh322041wjawrd4xzvb4vj28pza1zlx4iv1wp9lc0";
   };
 
   jarsrc = fetchurl {
     # NOTE: This is actually a .jar, Github has issues
     url = "https://github.com/technomancy/leiningen/releases/download/${version}/${pname}-${version}-standalone.zip";
-    sha256 = "1y2mva5s2w2szzn1b9rhz0dvkffls4ravii677ybcf2w9wd86z7a";
+    sha256 = "0v3hi2rv3zk1wrlfb4cdppmpi9flrfn2klqpad2g0z9lh2a36g0f";
   };
 
   JARNAME = "${pname}-${version}-standalone.jar";
