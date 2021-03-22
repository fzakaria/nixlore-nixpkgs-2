From: "Christian Kauhaus" <christian@kauhaus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steghide-0.5.1: mark as insecure
Date: Mon, 22 Mar 2021 17:55:08 +0000
Message-ID: <117257.patch.daac3e63535f@nixpkgs.nixlore.dev>
In-Reply-To: <117257@nixpkgs.nixlore.dev>
References: <117257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117257/commits/daac3e63535fcfe364e1f8500581a6e8f0dc123e
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is considered insecure (weak RNG seeding). As it has seen
no upstream activity for 18 years, a bug fix is unlikely.

See also:

* CVE-2021-27211
* https://discourse.nixos.org/t/removal-of-insecure-steghide-package/12071

Re #116923
---
 pkgs/tools/security/steghide/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/steghide/default.nix b/pkgs/tools/security/steghide/default.nix
index 5ac40e0a0474..b12a0616bd40 100644
--- a/pkgs/tools/security/steghide/default.nix
+++ b/pkgs/tools/security/steghide/default.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
     description = "Steganography program that is able to hide data in various kinds of image- and audio-files";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    knownVulnerabilities = [ "CVE-2021-27211" ];
   };
 }
