From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/interpreters/erlang/generic-builder.nix
Date: Sat, 13 Feb 2021 10:42:22 +0000
Message-ID: <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
In-Reply-To: <112989@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989/commits/fb0c10bbdb8368b38fb618115efe1fefb8f8c83f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index f78c8e937b49..4a99d9009953 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -82,7 +82,7 @@ in stdenv.mkDerivation ({
     ./otp_build autoconf
   '';
 
-  configureFlags = [ "--with-ssl=${opensslPackage.dev}" ]
+  configureFlags = [ "--with-ssl=${lib.getDev opensslPackage}" ]
     ++ optional enableThreads "--enable-threads"
     ++ optional enableSmpSupport "--enable-smp-support"
     ++ optional enableKernelPoll "--enable-kernel-poll"
