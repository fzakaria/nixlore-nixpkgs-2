From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squid: enable parallel building
Date: Fri, 30 Sep 2022 17:33:14 +0000
Message-ID: <193747.patch.adeda8b9b9dc@nixpkgs.nixlore.dev>
In-Reply-To: <193747@nixpkgs.nixlore.dev>
References: <193747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193747/commits/adeda8b9b9dce085f3377306ea0b2319d93bd119
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1ec1f33b61a6e7647bd5b84cfdc007a2f8105c7)
---
 pkgs/servers/squid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 7283c7c50223..ea79b5782573 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
     perl openldap db cyrus_sasl expat libxml2 openssl
   ] ++ lib.optionals stdenv.isLinux [ libcap pam systemd ];
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--enable-ipv6"
     "--disable-strict-error-checking"
