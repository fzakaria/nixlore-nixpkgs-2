From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-backup: 1.6.0 -> 2.0.0
Date: Mon, 05 Sep 2022 14:19:39 +0000
Message-ID: <189859.patch.f96f77c909d8@nixpkgs.nixlore.dev>
In-Reply-To: <189859@nixpkgs.nixlore.dev>
References: <189859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189859/commits/f96f77c909d8d2a0b81b5404889f5ed4d05cefa3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add version test.
---
 .../database/clickhouse-backup/default.nix    | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/database/clickhouse-backup/default.nix b/pkgs/development/tools/database/clickhouse-backup/default.nix
index a9ced9472ded..a4d5910abc32 100644
--- a/pkgs/development/tools/database/clickhouse-backup/default.nix
+++ b/pkgs/development/tools/database/clickhouse-backup/default.nix
@@ -1,25 +1,38 @@
-{ buildGoModule, lib, fetchFromGitHub }:
+{ buildGoModule
+, clickhouse-backup
+, fetchFromGitHub
+, lib
+, testers
+}:
 
 buildGoModule rec {
   pname = "clickhouse-backup";
-  version = "1.6.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "AlexAkulov";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-wvF81bzNW1ps+iZ9HDmE91vciD8l8dO0HS5XGUDa+AA=";
+    sha256 = "sha256-PIn90tz/FnUr4MGKZfLcP0hmF3eqKGB+1gKwfgtk/70=";
   };
 
-  vendorSha256 = "sha256-7pKaIhIqINy7A/QE9teVT/S2ho9atnKcixk8y5DEuVk=";
+  vendorSha256 = "sha256-aPVzXZ7wjVtxjJXhbDlvBhdzoYsvii6OKUaQryrjaNc=";
+
+  ldflags = [
+    "-X main.version=${version}"
+  ];
 
   postConfigure = ''
     export CGO_ENABLED=0
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = clickhouse-backup;
+  };
+
   meta = with lib; {
-    homepage = "https://github.com/AlexAkulov/clickhouse-backup";
     description = "Tool for easy ClickHouse backup and restore with cloud storages support";
+    homepage = "https://github.com/AlexAkulov/clickhouse-backup";
     license = licenses.mit;
     maintainers = with maintainers; [ ma27 ];
     platforms = platforms.linux;
