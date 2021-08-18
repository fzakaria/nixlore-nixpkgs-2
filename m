From: "Frederik Ramcke" <757280+EggBaconAndSpam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-21.05] mupdf: patch for CVE-2021-37220
Date: Wed, 18 Aug 2021 00:16:07 +0000
Message-ID: <134574.patch.3a4b1e7ff24e@nixpkgs.nixlore.dev>
In-Reply-To: <134574@nixpkgs.nixlore.dev>
References: <134574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134574/commits/3a4b1e7ff24eee1ac7b4669bc7f0860a8a602809
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref #133966
---
 pkgs/applications/misc/mupdf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 21c699da3fac..f23ca82074f6 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -60,6 +60,11 @@ stdenv.mkDerivation rec {
       url = "http://git.ghostscript.com/?p=mupdf.git;a=patch;h=cee7cefc610d42fd383b3c80c12cbc675443176a";
       sha256 = "18g9jsj90jnqibaff8pqi70a7x8ygc3sh4jl4xnvlv8vr7fxxbh6";
     })
+    (fetchpatch {
+      name = "CVE-2021-37220.patch";
+      url = "http://git.ghostscript.com/?p=mupdf.git;a=patch;h=f5712c9949d026e4b891b25837edd2edc166151f";
+      sha256 = "1zyw6w6zr7k2akpzkyycj2zzw3y5qc7afsn1ysklfj2rvb6cnsx3";
+    })
   ];
 
   postPatch = ''
