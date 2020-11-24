From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: reproducible
Date: Tue, 24 Nov 2020 09:12:09 +0000
Message-ID: <104753.patch.93ca985e4b39@nixpkgs.nixlore.dev>
In-Reply-To: <104753@nixpkgs.nixlore.dev>
References: <104753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104753/commits/93ca985e4b390f70f2486d4863698c1680ba927f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

g++ used for SIMD operations will mangle names. Options are to either
disable SIMD, or provide deterministic mangling via -frandom-seed
---
 pkgs/applications/networking/sync/rsync/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index e07fecbf8936..c1d61625da72 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
                 ++ stdenv.lib.optional enableXXHash xxHash;
   nativeBuildInputs = [perl];
 
+  preConfigure = ''
+    export CXXFLAGS="$CXXFLAGS -frandom-seed=123456"
+  '';
+
   configureFlags = [
     "--with-nobody-group=nogroup"
 
