From: "Mohamed Jumail" <jumail641@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added module Proc::Daemon
Date: Sun, 16 Jul 2023 14:04:06 +0000
Message-ID: <243809.patch.90c5a9270da9@nixpkgs.nixlore.dev>
In-Reply-To: <243809@nixpkgs.nixlore.dev>
References: <243809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243809/commits/90c5a9270da9e79253bc74565d110936087572de
X-GitHub-Login: Jumail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b79c2cd99bfc..5609850a1b67 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20229,6 +20229,21 @@ with self; {
     };
   };
 
+  ProcDaemon = buildPerlPackage {
+    pname = "Proc-Daemon";
+    version = "0.23";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AK/AKREAL/Proc-Daemon-0.23.tar.gz";
+      sha256 = "34c0b85b7948b431cbabc97cee580835e515ccf43badbd8339eb109474089b69";
+    };
+    buildInputs = [ ProcProcessTable ];
+    meta = {
+      homepage = "https://github.com/akreal/Proc-Daemon";
+      description = "Run Perl program(s) as a daemon process";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   ProcProcessTable = buildPerlPackage {
     pname = "Proc-ProcessTable";
     version = "0.59";
