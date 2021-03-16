From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Tue, 16 Mar 2021 18:22:30 +0000
Message-ID: <112695.c800500797@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-800500797
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging bed86681367c1f57324249db181d142e2efc1f0b
```
Your branch is up to date with 'upstream/staging' (bed86681367c1f57324249db181d142e2efc1f0b).
rick@nixos-asus:~/nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.harfbuzz
error: builder for '/nix/store/9svk1903cj7llwhzm0jwlxcfq7rkiirk-gtk-doc-1.33.2-aarch64-unknown-linux-gnu.drv' failed with exit code 2;
       last 10 log lines:
       >     p, stdout, stderr = mesonlib.Popen_safe(cmd)
       >   File "/nix/store/pb8yg45560clhm1xqgvrsivfax1p70mq-meson-0.57.1/lib/python3.8/site-packages/mesonbuild/mesonlib/universal.py", line 1320, in Popen_safe
       >     p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
       >   File "/nix/store/sjifaa6ykigz6jxdmgvdnyp36yq7zkbr-python3-3.8.8/lib/python3.8/subprocess.py", line 858, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >   File "/nix/store/sjifaa6ykigz6jxdmgvdnyp36yq7zkbr-python3-3.8.8/lib/python3.8/subprocess.py", line 1596, in _execute_child
       >     self._posix_spawn(args, executable, env, restore_signals,
       >   File "/nix/store/sjifaa6ykigz6jxdmgvdnyp36yq7zkbr-python3-3.8.8/lib/python3.8/subprocess.py", line 1547, in _posix_spawn
       >     self.pid = os.posix_spawn(executable, args, env, **kwargs)
       > OSError: [Errno 8] Exec format error: '/nix/store/h0ic6bhzhnd0ngcskz7739fkh3p392a5-python3-3.8.8-aarch64-unknown-linux-gnu/bin/python3'
       For full logs, run 'nix log /nix/store/9svk1903cj7llwhzm0jwlxcfq7rkiirk-gtk-doc-1.33.2-aarch64-unknown-linux-gnu.drv'.
error: 1 dependencies of derivation '/nix/store/hh2pfkdvfcy7sjj45kxx24j0r46jmmry-glib-2.66.4-aarch64-unknown-linux-gnu.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pyf3dlwz7lv57af158aw5dgbxzya0czb-harfbuzz-2.7.4-aarch64-unknown-linux-gnu.drv' failed to build
```
Something broken in gtk-doc on staging, I think @SuperSandro2000 saw the same on a PR I made. Or maybe meson itself broken?

I pulled this in for my own tree, and there it builds (possibly something newer on staging broke it). Or my own patches to asciidoc make the difference, that's also possible. So this patch probably works as intended.

This is the patch for asciidoc, maybe it helps? Probably unrelated though.
```diff

diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index 849da7e606c..95e9f0c7280 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -21,6 +21,7 @@
 #, epubcheck ? null
 , gnused ? null
 , coreutils ? null
+, buildPackages
 
 # if true, enable all the below filters and backends
 , enableExtraPlugins ? false
@@ -257,8 +258,8 @@ stdenv.mkDerivation rec {
         -i a2x.py
   '' else ''
     sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml')|" \
-        -e "s|^XSLTPROC =.*|XSLTPROC = '${libxslt.bin}/bin/xsltproc'|" \
-        -e "s|^XMLLINT =.*|XMLLINT = '${libxml2.bin}/bin/xmllint'|" \
+        -e "s|^XSLTPROC =.*|XSLTPROC = '${buildPackages.libxslt.bin}/bin/xsltproc'|" \
+        -e "s|^XMLLINT =.*|XMLLINT = '${buildPackages.libxml2.bin}/bin/xmllint'|" \
         -i a2x.py
   '') + ''
     patchShebangs .
```
