From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spark, spark_3_1, spark_2_4: add CVE-2023-22946 to knownVulnerabilities
Date: Wed, 10 May 2023 21:15:30 +0000
Message-ID: <231166.patch.f32d97c5c4a1@nixpkgs.nixlore.dev>
In-Reply-To: <231166@nixpkgs.nixlore.dev>
References: <231166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231166/commits/f32d97c5c4a1a95d1440cc1871065847b1ee2a37
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/spark/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index e30a1214c3ae..cd2f86d0e8d1 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -76,16 +76,21 @@ in
     pname = "spark";
     version = "3.2.2";
     sha256 = "sha256-yKoTyD/IqvsJQs0jB67h1zqwYaLuikdoa5fYIXtvhz0=";
+    extraMeta.knownVulnerabilities = [ "CVE-2023-22946" ];
   };
   spark_3_1 = spark rec {
     pname = "spark";
     version = "3.1.3";
     sha256 = "sha256-RIQyN5YjxFLfNIrETR3Vv99zsHxt77rhOXHIThCI2Y8=";
+    extraMeta.knownVulnerabilities = [ "CVE-2023-22946" ];
   };
   spark_2_4 = spark rec {
     pname = "spark";
     version = "2.4.8";
     sha256 = "1mkyq0gz9fiav25vr0dba5ivp0wh0mh7kswwnx8pvsmb6wbwyfxv";
-    extraMeta.knownVulnerabilities = [ "CVE-2021-38296" ];
+    extraMeta.knownVulnerabilities = [
+      "CVE-2021-38296"
+      "CVE-2023-22946"
+    ];
   };
 }
