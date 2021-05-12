From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] bind: add patch for CVE-2020-8624
Date: Wed, 12 May 2021 19:46:43 +0000
Message-ID: <122758.patch.8696810d5206@nixpkgs.nixlore.dev>
In-Reply-To: <122758@nixpkgs.nixlore.dev>
References: <122758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122758/commits/8696810d5206321d54906d3d0aa9761a13b20369
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes available for the 9.11 and 9.16 series are effectively identical,
implying this is valid to port

prescribed fix consists of three patches, but the other two are purely
test additions, and we don't run the tests
---
 pkgs/servers/dns/bind/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index f7440468868e..15b033aa01ae 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.isc.org/isc-projects/bind9/commit/6ed167ad0a647dff20c8cb08c944a7967df2d415.patch";
       sha256 = "1r191hvqabq8bpnik8hmx7qirghfv48fhrzzmiq8vbjmwkbvvjrj";
     })
+    (fetchpatch {
+      name = "CVE-2020-8624.patch";
+      url = "https://gitlab.isc.org/isc-projects/bind9/commit/7630a64141a997b5247d9ad4a7dfff6ac6d9a485.patch";
+      sha256 = "01xbi0nrl9zqv8yih92x2xman23dr8lbkxy4frrzsikfak41s1zd";
+    })
   ];
 
   nativeBuildInputs = [ perl ];
