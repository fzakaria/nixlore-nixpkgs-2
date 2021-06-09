From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] xnu: Fix python3 patch
Date: Wed, 09 Jun 2021 22:27:39 +0000
Message-ID: <126411.patch.83f1f891c875@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/83f1f891c87513ed615ee919ce3cdd68f52d6833
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts 7da313e10a2b73b05f27a2f6bfeafa1c1d37ce8b because it's no
longer necessary.
---
 .../darwin/apple-source-releases/xnu/python3.patch           | 2 +-
 pkgs/stdenv/darwin/make-bootstrap-tools.nix                  | 5 +----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/python3.patch b/pkgs/os-specific/darwin/apple-source-releases/xnu/python3.patch
index 10778406c8e0..9f29376187f4 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/python3.patch
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/python3.patch
@@ -18,7 +18,7 @@ index 73b2db4..d354ba0 100755
 -	m = id_name_pattern.match(line)
 -	if m:
 +        m = id_name_pattern.match(line)
-+    if m:
++        if m:
              code_table += [(int(m.group(1),base=16), m.group(2))]
  
  # emit typedef:
diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 434eadb38bf0..536bf251a940 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -33,10 +33,7 @@ in rec {
   curl_ = curlMinimal.override (args: { gssSupport = false; http2Support = false; });
 
   # Avoid stdenv rebuild.
-  Libsystem_ = (darwin.Libsystem.override (args:
-    { xnu = darwin.xnu.overrideAttrs (oldAttrs:
-      { patches = [ ./fixed-xnu-python3.patch ]; });
-    })).overrideAttrs (oldAttrs:
+  Libsystem_ = darwin.Libsystem.overrideAttrs (oldAttrs:
     { installPhase = oldAttrs.installPhase + ''
         cat <<EOF > $out/include/TargetConditionals.h
         #ifndef __TARGETCONDITIONALS__
