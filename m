From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solr: 8.6.3 -> 8.9.0
Date: Sat, 24 Apr 2021 17:44:17 +0000
Message-ID: <120556.patch.8a90e819f614@nixpkgs.nixlore.dev>
In-Reply-To: <120556@nixpkgs.nixlore.dev>
References: <120556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120556/commits/8a90e819f6144271d5abb4a07c8538e52d2f4625
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-29262, CVE-2021-29943 and CVE-2021-27905.

https://solr.apache.org/security.html#cve-2021-27905-ssrf-vulnerability-with-the-replication-handler
https://solr.apache.org/security.html#cve-2021-29262-misapplied-zookeeper-acls-can-result-in-leakage-of-configured-authentication-and-authorization-settings
https://solr.apache.org/security.html#cve-2021-29943-apache-solr-unprivileged-users-may-be-able-to-perform-unauthorized-readwrite-to-collections
---
 pkgs/servers/search/solr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/solr/default.nix b/pkgs/servers/search/solr/default.nix
index 479a7616ae15..06be1f7741c8 100644
--- a/pkgs/servers/search/solr/default.nix
+++ b/pkgs/servers/search/solr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "solr";
-  version = "8.6.3";
+  version = "8.9.0";
 
   src = fetchurl {
     url = "mirror://apache/lucene/${pname}/${version}/${pname}-${version}.tgz";
-    sha256 = "0mbbmamajamxzcvdlrzx9wmv26kg9nhg9bzazk176dhhx3rjajf2";
+    sha256 = "0qnslg2kdrkjwlvr45b6480pv4aym3lj9bjvrb0yl61kc3h71jf9";
   };
 
   nativeBuildInputs = [ makeWrapper ];
