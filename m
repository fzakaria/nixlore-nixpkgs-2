From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.pillow: add patch for CVE-2021-25287 & CVE-2021-25288
Date: Wed, 12 May 2021 19:46:53 +0000
Message-ID: <122758.patch.17a715465bc8@nixpkgs.nixlore.dev>
In-Reply-To: <122758@nixpkgs.nixlore.dev>
References: <122758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122758/commits/17a715465bc844b2059f29ea82b8181b1d0f5257
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch needing adaptation because upstream ran clang-format on their tree
---
 .../7.2.0-CVE-2021-25287-CVE-2021-25288.patch | 90 +++++++++++++++++++
 .../python-modules/pillow/default.nix         | 21 +++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/development/python-modules/pillow/7.2.0-CVE-2021-25287-CVE-2021-25288.patch

diff --git a/pkgs/development/python-modules/pillow/7.2.0-CVE-2021-25287-CVE-2021-25288.patch b/pkgs/development/python-modules/pillow/7.2.0-CVE-2021-25287-CVE-2021-25288.patch
new file mode 100644
index 000000000000..b359c795d328
--- /dev/null
+++ b/pkgs/development/python-modules/pillow/7.2.0-CVE-2021-25287-CVE-2021-25288.patch
@@ -0,0 +1,90 @@
+Based on upstream 3bf5eddb89afdf690eceaa52bc4d3546ba9a5f87, modified by ris to
+apply without 46b7e86bab79450ec0a2866c6c0c679afb659d17
+
+Requires binary parts of original commit to be supplied separately.
+
+diff --git a/Tests/test_file_jpeg2k.py b/Tests/test_file_jpeg2k.py
+index 13ae09af59..5523d068b2 100644
+--- a/Tests/test_file_jpeg2k.py
++++ b/Tests/test_file_jpeg2k.py
+@@ -231,3 +231,19 @@ def test_parser_feed():
+ 
+     # Assert
+     assert p.image.size == (640, 480)
++
++
++@pytest.mark.parametrize(
++    "test_file",
++    [
++        "Tests/images/crash-4fb027452e6988530aa5dabee76eecacb3b79f8a.j2k",
++        "Tests/images/crash-7d4c83eb92150fb8f1653a697703ae06ae7c4998.j2k",
++        "Tests/images/crash-ccca68ff40171fdae983d924e127a721cab2bd50.j2k",
++        "Tests/images/crash-d2c93af851d3ab9a19e34503626368b2ecde9c03.j2k",
++    ],
++)
++def test_crashes(test_file):
++    with open(test_file, "rb") as f:
++        with Image.open(f) as im:
++            # Valgrind should not complain here
++            im.load()
+diff --git a/src/libImaging/Jpeg2KDecode.c b/src/libImaging/Jpeg2KDecode.c
+index a2a7354dbe..aa4fc58f7a 100644
+--- a/src/libImaging/Jpeg2KDecode.c
++++ b/src/libImaging/Jpeg2KDecode.c
+@@ -644,7 +644,7 @@ j2k_decode_entry(Imaging im, ImagingCodecState state) {
+     j2k_unpacker_t unpack = NULL;
+     size_t buffer_size = 0, tile_bytes = 0;
+     unsigned n, tile_height, tile_width;
+-    int components;
++    int total_component_width = 0;
+ 
+     stream = opj_stream_create(BUFFER_SIZE, OPJ_TRUE);
+ 
+@@ -814,23 +814,40 @@ j2k_decode_entry(Imaging im, ImagingCodecState state) {
+             goto quick_exit;
+         }
+ 
++        if (tile_info.nb_comps != image->numcomps) {
++            state->errcode = IMAGING_CODEC_BROKEN;
++            state->state = J2K_STATE_FAILED;
++            goto quick_exit;
++        }
++
+         /* Sometimes the tile_info.datasize we get back from openjpeg
+-           is less than numcomps*w*h, and we overflow in the
++           is less than sum(comp_bytes)*w*h, and we overflow in the
+            shuffle stage */
+ 
+         tile_width = tile_info.x1 - tile_info.x0;
+         tile_height = tile_info.y1 - tile_info.y0;
+-        components = tile_info.nb_comps == 3 ? 4 : tile_info.nb_comps;
+-        if (( tile_width > UINT_MAX / components ) ||
+-            ( tile_height > UINT_MAX / components ) ||
+-            ( tile_width > UINT_MAX / (tile_height * components )) ||
+-            ( tile_height > UINT_MAX / (tile_width * components ))) {
++
++        /* Total component width = sum (component_width) e.g, it's
++         legal for an la file to have a 1 byte width for l, and 4 for
++         a. and then a malicious file could have a smaller tile_bytes
++        */
++
++        for (n=0; n < tile_info.nb_comps; n++) {
++            // see csize /acsize calcs
++            int csize = (image->comps[n].prec + 7) >> 3;
++            csize = (csize == 3) ? 4 : csize;
++            total_component_width += csize;
++        }
++        if ((tile_width > UINT_MAX / total_component_width) ||
++            (tile_height > UINT_MAX / total_component_width) ||
++            (tile_width > UINT_MAX / (tile_height * total_component_width)) ||
++            (tile_height > UINT_MAX / (tile_width * total_component_width))) {
+             state->errcode = IMAGING_CODEC_BROKEN;
+             state->state = J2K_STATE_FAILED;
+             goto quick_exit;
+         }
+ 
+-        tile_bytes = tile_width * tile_height * components;
++        tile_bytes = tile_width * tile_height * total_component_width;
+ 
+         if (tile_bytes > tile_info.data_size) {
+             tile_info.data_size = tile_bytes;
diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index bca6f33f1a35..91ec63a928b1 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -86,6 +86,7 @@ buildPythonPackage rec {
       url = "https://github.com/python-pillow/Pillow/commit/480f6819b592d7f07b9a9a52a7656c10bbe07442.patch";
       sha256 = "0d7797g0lib3szz5w41b7winpdxcnbf35y4fpyklb49f753wl972";
     })
+    ./7.2.0-CVE-2021-25287-CVE-2021-25288.patch
   ];
 
   # patching mechanism doesn't work with binary files, but the commits contain
@@ -206,6 +207,26 @@ buildPythonPackage rec {
       sha256 = "1y6317hfvmlcnkbf2qy6a7i8zxgydi9s8lagb21fn2a3k1igymha";
       path = "Tests/images/oom-8ed3316a4109213ca96fb8a256a0bfefdece1461.icns";
     }
+    { # needed by 7.2.0-CVE-2021-25287-CVE-2021-25288.patch
+      commit = "3bf5eddb89afdf690eceaa52bc4d3546ba9a5f87";
+      sha256 = "1rsjr6nsljghs6v0vp671bffpw3sj5b57g23mcd0acj4qsm9rjdy";
+      path = "Tests/images/crash-4fb027452e6988530aa5dabee76eecacb3b79f8a.j2k";
+    }
+    { # needed by 7.2.0-CVE-2021-25287-CVE-2021-25288.patch
+      commit = "3bf5eddb89afdf690eceaa52bc4d3546ba9a5f87";
+      sha256 = "13immd1h2cwcj9vf1g7v1yrhwnbk50dqz447fzjz4m1zsp17627i";
+      path = "Tests/images/crash-7d4c83eb92150fb8f1653a697703ae06ae7c4998.j2k";
+    }
+    { # needed by 7.2.0-CVE-2021-25287-CVE-2021-25288.patch
+      commit = "3bf5eddb89afdf690eceaa52bc4d3546ba9a5f87";
+      sha256 = "0xdnaayjj6n9mzpxpprq6508p0w618l2c6y2jgbs36gmj21smpis";
+      path = "Tests/images/crash-ccca68ff40171fdae983d924e127a721cab2bd50.j2k";
+    }
+    { # needed by 7.2.0-CVE-2021-25287-CVE-2021-25288.patch
+      commit = "3bf5eddb89afdf690eceaa52bc4d3546ba9a5f87";
+      sha256 = "1czlvbdc89bcq48cgf1kay3ncbgag4i1pz555g8cm4dxxirv5j0x";
+      path = "Tests/images/crash-d2c93af851d3ab9a19e34503626368b2ecde9c03.j2k";
+    }
   ];
 
   # Disable imagefont tests, because they don't work well with infinality:
