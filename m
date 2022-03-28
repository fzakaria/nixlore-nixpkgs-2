From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: apply CVE-2022-27227 patch
Date: Mon, 28 Mar 2022 13:33:32 +0000
Message-ID: <166077.patch.23f00f3878ad@nixpkgs.nixlore.dev>
In-Reply-To: <166077@nixpkgs.nixlore.dev>
References: <166077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166077/commits/23f00f3878ad338f3861bc6737f76388d3fdb11f
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/pdns-recursor/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
index a26d6a6131cf..1dda03c4577e 100644
--- a/pkgs/servers/dns/pdns-recursor/default.nix
+++ b/pkgs/servers/dns/pdns-recursor/default.nix
@@ -12,6 +12,14 @@ stdenv.mkDerivation rec {
     sha256 = "1avvs1wpck0rahx80xnnaw94hdrfbhi1jdvgg1zpac26mzab4kdd";
   };
 
+  patches = [
+    # Patch for CVE-2022-27227
+    (fetchurl {
+      url = "https://downloads.powerdns.com/patches/2022-01/rec-4.5.7-ixfr.diff";
+      sha256 = "12d43ld6fh4j2iaidjjvrl1x71zscm4frr2sa2dx4749dwia41a1";
+     })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     boost openssl systemd
