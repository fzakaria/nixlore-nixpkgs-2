From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] openssh: add bashNonInteractive for the ssh-copy-id shebang
Date: Sun, 13 Dec 2026 20:23:15 +0000
Message-ID: <602000.patch.500e6f0275fc@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/500e6f0275fc03b3f1ea4d06e1fbbaccfe0a3c80
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d439dba5f2b0..8670d8fbb590 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -18,6 +18,7 @@
   fetchurl,
   fetchpatch,
   autoreconfHook,
+  bashNonInteractive,
   withAudit ? false,
   audit,
   libcap_ng,
@@ -101,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withKerberos pkgs.krb5
   ++ extraNativeBuildInputs;
   buildInputs = [
+    bashNonInteractive # Shebang of bin/ssh-copy-id
     zlib
     libedit
   ]
