From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astroid: disable hardware accelerated HTML rendering
Date: Tue, 06 Sep 2022 07:18:30 +0000
Message-ID: <189964.patch.d6bd0e45be92@nixpkgs.nixlore.dev>
In-Reply-To: <189964@nixpkgs.nixlore.dev>
References: <189964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189964/commits/d6bd0e45be926ea20ff8b9b1190b1d57980ced69
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes problems for some users. For affected people,
the thread view becomes non-functional.

See also https://github.com/NixOS/nixpkgs/pull/169170
---
 pkgs/applications/networking/mailreaders/astroid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index 739f45fd4ee9..e5291df7b84a 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -50,8 +50,10 @@ stdenv.mkDerivation rec {
   pythonPath = with python3.pkgs; requiredPythonModules [ pygobject3 ] ++ extraPythonPackages;
   preFixup = ''
     buildPythonPath "$out $pythonPath"
+    # fixes mail display blank screen, see https://github.com/astroidmail/astroid/issues/717
     gappsWrapperArgs+=(
       --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
     )
   '';
 
