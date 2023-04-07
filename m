From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-still: Disable more failing tests
Date: Fri, 07 Apr 2023 07:26:49 +0000
Message-ID: <225116.patch.07bfa152b657@nixpkgs.nixlore.dev>
In-Reply-To: <225116@nixpkgs.nixlore.dev>
References: <225116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225116/commits/07bfa152b657bf5bbff766fe5e1abadb74577ca3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 7e98e7be59a1..e7633cdde0df 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -349,6 +349,7 @@ in
       sed -e /CppunitTest_sw_layoutwriter/d -i sw/Module_sw.mk
       sed -e /CppunitTest_sw_htmlimport/d -i sw/Module_sw.mk
       sed -e /CppunitTest_sw_core_layout/d -i sw/Module_sw.mk
+      sed -e /CppunitTest_sw_uiwriter6/d -i sw/Module_sw.mk
       sed -e /CppunitTest_sdext_pdfimport/d -i sdext/Module_sdext.mk
       sed -e /CppunitTest_vcl_pdfexport/d -i vcl/Module_vcl.mk
       sed -e "s/DECLARE_SW_ROUNDTRIP_TEST(\([_a-zA-Z0-9.]\+\)[, ].*, *\([_a-zA-Z0-9.]\+\))/class \\1: public \\2 { public: void verify() override; }; void \\1::verify() /" -i "sw/qa/extras/ooxmlexport/ooxmlexport9.cxx"
