From: =?utf-8?q?Micha=C5=82_Grygierzec?= <michal.grygierzec@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Fix hostname test
Date: Sat, 30 Sep 2023 14:07:34 +0000
Message-ID: <258199.patch.ba820f8e6379@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/ba820f8e63798e85d3d3bb903af22d2f77aae6ff
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 6122e2ffeb83..d401072d54d9 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -40,8 +40,9 @@ let
         assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
         # The FQDN, domain name, and hostname detection should work as expected:
-        assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-        assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+        assert "${hostName}" == machine.succeed("hostname --fqdn").strip()
+        assert "${optionalString (domain != null) domain}" == machine.succeed("hostname -y").replace("(none)", "").strip()
+
         assert (
             "${hostName}"
             == machine.succeed(
@@ -53,17 +54,17 @@ let
         assert (
             "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
         )
+
         assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
         # 127.0.0.2 should resolve back to the FQDN and hostname:
-        fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
+        fqdn_or_host = "${hostName}${optionalString (domain != null) ".${domain}"}"
         assert (
-            fqdn_and_host_name
+            fqdn_or_host
             == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
         )
       '';
     };
-
 in
 {
   noExplicitDomain = makeHostNameTest "ahost" null null;
