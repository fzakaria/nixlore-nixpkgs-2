From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aerc: add version test and fix version
Date: Sun, 08 Oct 2023 22:44:34 +0000
Message-ID: <259861.patch.d0981725e544@nixpkgs.nixlore.dev>
In-Reply-To: <259861@nixpkgs.nixlore.dev>
References: <259861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259861/commits/d0981725e544b4533332795aa440b7e15fa347f9
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aerc has not updated it's hardcoded version number because it usually
just grabs the version number from the git repo, which we don't do here
---
 .../networking/mailreaders/aerc/default.nix       | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 4ca892d13125..1a0d765b8972 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -8,6 +8,9 @@
 , w3m
 , dante
 , gawk
+, testers
+, aerc
+, fetchpatch
 }:
 
 buildGoModule rec {
@@ -31,6 +34,13 @@ buildGoModule rec {
 
   patches = [
     ./runtime-libexec.patch
+    # Fixes version number for 0.16.0
+    # Remove for the next release
+    (fetchpatch {
+      name = "version.patch";
+      url = "https://git.sr.ht/~rjarry/aerc/commit/d179485eefe50da9d21abdd392cffd865e369509.patch";
+      hash = "sha256-eSCAxUrKGjBf3jYiVdDqi+jFmj5NiFla2IQu6qFO+BA=";
+    })
   ];
 
   postPatch = ''
@@ -68,6 +78,11 @@ buildGoModule rec {
     patchShebangs $out/libexec/aerc/filters
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = aerc;
+    command = "aerc -v";
+  };
+
   meta = with lib; {
     description = "An email client for your terminal";
     homepage = "https://aerc-mail.org/";
