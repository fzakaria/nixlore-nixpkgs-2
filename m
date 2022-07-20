From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glibc: remove obsolete configure option
Date: Wed, 20 Jul 2022 22:52:01 +0000
Message-ID: <182281.patch.34b92568d1de@nixpkgs.nixlore.dev>
In-Reply-To: <182281@nixpkgs.nixlore.dev>
References: <182281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182281/commits/34b92568d1dead83fef0a2e6bc6f466e9ba8cfae
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://sourceware.org/bugzilla/show_bug.cgi?id=27872
---
 pkgs/development/libraries/glibc/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 2fc89a968f88..cc6667e54bf1 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -178,7 +178,6 @@ stdenv.mkDerivation ({
     [ "-C"
       "--enable-add-ons"
       "--sysconfdir=/etc"
-      "--enable-stackguard-randomization"
       "--enable-bind-now"
       (lib.withFeatureAs withLinuxHeaders "headers" "${linuxHeaders}/include")
       (lib.enableFeature profilingLibraries "profile")
