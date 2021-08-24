From: "ostylk" <ostylk@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mailpile: install user documentation
Date: Tue, 24 Aug 2021 10:48:07 +0000
Message-ID: <135543.patch.4b7b28b64ef9@nixpkgs.nixlore.dev>
In-Reply-To: <135543@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543/commits/4b7b28b64ef99d1ce41a3e5c0bc86ec9a5ae9b05
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailpile/default.nix          | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index 78d0c0c37225..07afef716479 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -8,7 +8,8 @@ python2Packages.buildPythonApplication rec {
     owner = "mailpile";
     repo = "Mailpile";
     rev = version;
-    sha256 = "gZqVDvOhVYBEMVPwzTzCWFW8DSrwq0W6cfKV3kgi8o4=";
+    sha256 = "pw0DRwAeOHRKcgI3C/D0DU0rKrfPCI/Qfj8//J4fCsw=";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
@@ -33,10 +34,16 @@ python2Packages.buildPythonApplication rec {
     pysocks
   ];
 
+  outputs = [ "out" "doc" ];
+
   postInstall = ''
     wrapProgram $out/bin/mailpile \
       --prefix PATH ":" "${lib.makeBinPath [ gnupg openssl tor ]}" \
       --set-default MAILPILE_SHARED "$out/share/mailpile"
+
+      # Install package documentation
+      mkdir -p $doc/share/doc/mailpile
+      cp -r -t $doc/share/doc/mailpile $src/doc/*
   '';
 
   # No tests were found
