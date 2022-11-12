From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_lasem:_0.4.4_=E2=86=92_0.7.0?=
Date: Sat, 12 Nov 2022 11:31:52 +0000
Message-ID: <200071.c1312459332@nixpkgs.nixlore.dev>
In-Reply-To: <200071@nixpkgs.nixlore.dev>
References: <200071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200071#issuecomment-1312459332
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```patch
--- a/pkgs/development/libraries/lasem/default.nix
+++ b/pkgs/development/libraries/lasem/default.nix
@@ -15,6 +15,7 @@
 , gtk4
 , gitUpdater
 , goffice
+, libsegfault
 , makeFontsConf
 }:
 
@@ -64,6 +65,8 @@ stdenv.mkDerivation rec {
   preCheck = ''
     # Test complains “Fontconfig error: No writable cache directories”
     export HOME="$TMPDIR"
+    export LD_PRELOAD=${libsegfault}/lib/libsegfault.so
+    export SEGFAULT_SIGNALS=all
   '';
 
   passthru = {
```

I get a backtrace:

```
Bail out! GLib-GObject-FATAL-CRITICAL: g_object_ref: assertion 'G_IS_OBJECT (object)' failed
stderr:

(/build/source/build/tests/suite:2015): GLib-GObject-CRITICAL **: 11:03:44.363: g_object_ref: assertion 'G_IS_OBJECT (object)' failed
 0# (anonymous namespace)::segabort_handler(int) in /nix/store/3a06knhw98nnmmr6msa9n9ix4q8f10px-libsegfault-unstable-2022-11-12/lib/libsegfault.so
 1# 0x00007FFFF7A3DBF0 in /nix/store/ynn1by1qdl16q6qwwh2h7zkgrn36c6i8-glibc-2.35-163/lib/libc.so.6
 2# g_logv in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
 3# g_log in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
 4# g_object_ref in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libgobject-2.0.so.0
 5# lsm_svg_image_element_render at ../src/lsmsvgimageelement.c:96
 6# _transformed_render at ../src/lsmsvgelement.c:182
 7# _render at ../src/lsmsvgelement.c:153
 8# _transformed_render at ../src/lsmsvgelement.c:182
 9# _render at ../src/lsmsvgelement.c:153
10# _svg_element_render at ../src/lsmsvgsvgelement.c:150
11# _transformed_render at ../src/lsmsvgelement.c:182
12# lsm_svg_svg_element_render at ../src/lsmsvgsvgelement.c:165
13# lsm_svg_view_render at ../src/lsmsvgview.c:2700
14# lsm_dom_view_render at ../src/lsmdomview.c:293
15# render_test at ../tests/suite.c:86
16# g_test_run_suite_internal in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
17# g_test_run_suite_internal in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
18# g_test_run_suite_internal in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
19# g_test_run_suite_internal in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
20# g_test_run_suite_internal in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
21# g_test_run_suite in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
22# g_test_run in /nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/libglib-2.0.so.0
23# main at ../tests/suite.c:136
24# __libc_start_call_main in /nix/store/ynn1by1qdl16q6qwwh2h7zkgrn36c6i8-glibc-2.35-163/lib/libc.so.6
25# __libc_start_main_impl in /nix/store/ynn1by1qdl16q6qwwh2h7zkgrn36c6i8-glibc-2.35-163/lib/libc.so.6
26# _start in /build/source/build/tests/suite
```

It appears that loader is not created: https://github.com/mjakeman/lasem/blob/38fc87e0e3416ac6b2122da627c249cdeb8b3b52/src/lsmsvgimageelement.c#LL96C3-L96C3

Fixed that by adding librsvg.
