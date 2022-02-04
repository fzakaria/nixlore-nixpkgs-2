From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: Add CompressRawLzma to dependencies
Date: Fri, 04 Feb 2022 11:12:07 +0000
Message-ID: <158109.patch.8aacc4ef98ab@nixpkgs.nixlore.dev>
In-Reply-To: <158109@nixpkgs.nixlore.dev>
References: <158109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158109/commits/8aacc4ef98ab1206f5c9e17b0200a8b68467cb62
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7z2john.pl fails with error: "Can't locate Compress/Raw/Lzma.pm ...".
Add the CompressRawLzma package to dependencies to fix this issue.
---
 pkgs/tools/security/john/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
index e56e99909fff..be6514630f56 100644
--- a/pkgs/tools/security/john/default.nix
+++ b/pkgs/tools/security/john/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ gcc python3Packages.wrapPython perl makeWrapper ];
   propagatedBuildInputs = (with python3Packages; [ dpkt scapy lxml ]) ++ # For pcap2john.py
                           (with perlPackages; [ DigestMD4 DigestSHA1 GetoptLong # For pass_gen.pl
+                                                CompressRawLzma # For 7z2john.pl
                                                 perlldap ]); # For sha-dump.pl
                           # TODO: Get dependencies for radius2john.pl and lion2john-alt.pl
 
