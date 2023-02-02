From: "Alexey Lebedeff" <binarin@binarin.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad: fix lib3mf usage
Date: Thu, 02 Feb 2023 20:53:19 +0000
Message-ID: <214253.patch.301ea059039f@nixpkgs.nixlore.dev>
In-Reply-To: <214253@nixpkgs.nixlore.dev>
References: <214253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214253/commits/301ea059039f88247967a5353dd72182ab3c05d3
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While lib3mf was provided in `buildInputs`, it wasn't detected -
`pkg-config` was called on `lib3MF` name instead of the proper
`lib3mf`. Instead of relying on `pkg-config`, let's provide these
paths directly.

With this patch, 3MF option appears in "File > Export", and it's
version is listed in "Help > Library info".
---
 pkgs/applications/graphics/openscad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/openscad/default.nix b/pkgs/applications/graphics/openscad/default.nix
index 94c30fe0a321..241c7ca0d334 100644
--- a/pkgs/applications/graphics/openscad/default.nix
+++ b/pkgs/applications/graphics/openscad/default.nix
@@ -73,6 +73,11 @@ mkDerivation rec {
       "ENABLE_SPNAV=1"
       "SPNAV_INCLUDEPATH=${libspnav}/include"
       "SPNAV_LIBPATH=${libspnav}/lib"
+
+      # opescad tries to use pkg-config on lib3MF name, instead of the proper lib3fm
+      # let's help it to find the library
+      "LIB3MF_INCLUDEPATH=${lib3mf.dev}/include/lib3mf/Bindings/Cpp"
+      "LIB3MF_LIBPATH=${lib3mf}/lib"
     ];
 
   enableParallelBuilding = true;
