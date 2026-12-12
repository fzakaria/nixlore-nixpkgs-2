From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] extract_url: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:09:00 +0000
Message-ID: <601516.patch.8f5a2afb9a77@nixpkgs.nixlore.dev>
In-Reply-To: <601516@nixpkgs.nixlore.dev>
References: <601516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601516/commits/8f5a2afb9a77052ae17a9265c3562b21a0824917
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extract_url/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/extract_url/package.nix b/pkgs/by-name/ex/extract_url/package.nix
index 96a13ab7a562..528e7fcbea2c 100644
--- a/pkgs/by-name/ex/extract_url/package.nix
+++ b/pkgs/by-name/ex/extract_url/package.nix
@@ -28,7 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "05589lp15jmcpbj4y9a3hmf6n2gsqrm4ybcyh3hd4j6pc7hmnhny";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    perlPackages.perl # podchecker, pod2man and the syntax check
+  ];
   buildInputs = [ perlPackages.perl ] ++ perlDeps;
 
   makeFlags = [ "prefix=$(out)" ];
