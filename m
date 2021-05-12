From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] bind: add patch for CVE-2020-8625
Date: Wed, 12 May 2021 19:46:44 +0000
Message-ID: <122758.patch.f3631d94a646@nixpkgs.nixlore.dev>
In-Reply-To: <122758@nixpkgs.nixlore.dev>
References: <122758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122758/commits/f3631d94a6463c34c27000e2815e90c23a0af880
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

single line of code affected, fixing an off-by-one calculation
---
 pkgs/servers/dns/bind/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 15b033aa01ae..5071ae2f2ce3 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.isc.org/isc-projects/bind9/commit/7630a64141a997b5247d9ad4a7dfff6ac6d9a485.patch";
       sha256 = "01xbi0nrl9zqv8yih92x2xman23dr8lbkxy4frrzsikfak41s1zd";
     })
+    (fetchpatch {
+      name = "CVE-2020-8625.patch";
+      url = "https://gitlab.isc.org/isc-projects/bind9/commit/b04cb88462863d762093760ffcfe1946200e30f5.patch";
+      sha256 = "14h57z1jpp4hbqp8wmdwnfwgz63v8zdcy1gzgjbwg8nbfy2h1gmk";
+    })
   ];
 
   nativeBuildInputs = [ perl ];
