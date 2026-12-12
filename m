From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bibtool: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:09:51 +0000
Message-ID: <601582.patch.9f90de47a12d@nixpkgs.nixlore.dev>
In-Reply-To: <601582@nixpkgs.nixlore.dev>
References: <601582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601582/commits/9f90de47a12dda5c86f2403b24adb2e1bef8f753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibtool/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bibtool/package.nix b/pkgs/by-name/bi/bibtool/package.nix
index c8f8be66dd6c..b4854f21916c 100644
--- a/pkgs/by-name/bi/bibtool/package.nix
+++ b/pkgs/by-name/bi/bibtool/package.nix
@@ -14,8 +14,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1ymq901ckaysq2n1bplk1064rb2njq9n30pii15w157y0lxcwd3i";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Perl for running test suite.
-  buildInputs = [ perl ];
+  nativeCheckInputs = [ perl ];
 
   # Uses K&R function definitions, which are not supported by GCC >= 14.
   # https://github.com/ge-ne/bibtool/pull/96
