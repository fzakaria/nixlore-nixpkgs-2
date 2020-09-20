From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: use gold linker to speedup build
Date: Sun, 20 Sep 2020 16:54:44 +0000
Message-ID: <98331.patch.c7d24de65a0c@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331/commits/c7d24de65a0c2ded90d0d2738b290f0160209d8c
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 78ee21349088..ffc7c3e79306 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -221,6 +221,7 @@ stdenv.mkDerivation ({
     "--with-clang-path=${llvmPackages.clang}/bin/clang"
     "--with-system-nspr"
     "--with-system-nss"
+    "--enable-linker=gold"
   ]
   ++ lib.optional (stdenv.isDarwin) "--disable-xcode-checks"
 
