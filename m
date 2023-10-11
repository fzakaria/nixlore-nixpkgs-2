From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/mkOptionType: small typo fix
Date: Wed, 11 Oct 2023 04:46:42 +0000
Message-ID: <260356.patch.bbfc4cac09d7@nixpkgs.nixlore.dev>
In-Reply-To: <260356@nixpkgs.nixlore.dev>
References: <260356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260356/commits/bbfc4cac09d70dadc79ae99edbe2e66bea837067
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add default.nix
---
 .../development/option-types.section.md       |  2 +-
 .../networking/firewalk/default.nix           | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/firewalk/default.nix

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 44bb3b4782e1..2ad3d6c4f949 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -528,7 +528,7 @@ The only required parameter is `name`.
 
 :   A string representation of the type function name.
 
-`definition`
+`description`
 
 :   Description of the type used in documentation. Give information of
     the type and any of its arguments.
diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
new file mode 100644
index 000000000000..d29bfb49a8b3
--- /dev/null
+++ b/pkgs/applications/networking/firewalk/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchurl
+, libnet
+, libpcap
+, libdnet
+}:
+
+stdenv.mkDerivation rec {
+    pname = "firewalk";
+    version = "master";
+
+    src = fetchurl {
+        url = "https://salsa.debian.org/pkg-security-team/firewalk/-/archive/debian/master/firewalk-debian-master.tar.gz";
+        hash = "sha256-d45Hm8WFTiVLPY2fPwnLdyapXLnBQaEJvzIgMdlzl08=";
+    };
+
+    buildInputs = [ libnet libpcap libdnet ];
+
+    meta = with lib; {
+        description = "A gateway ACL scanner";
+        homepage = "https://salsa.debian.org/pkg-security-team/firewalk";
+        licence = [  ];
+        maintainers = with maintainers; [  ];
+        platforms = platforms.linux;
+
+    };
+}
