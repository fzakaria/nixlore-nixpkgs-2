From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/nixos: convert top-level release notes file to CommonMark
Date: Tue, 07 Sep 2021 13:21:10 +0000
Message-ID: <136985.patch.aad6194b1938@nixpkgs.nixlore.dev>
In-Reply-To: <136985@nixpkgs.nixlore.dev>
References: <136985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136985/commits/aad6194b193880e0e82f64f5781f8649d09620e1
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../writing-documentation.chapter.xml         |  2 +-
 .../release-notes/release-notes.chapter.xml   | 23 ++++++++++++++++
 nixos/doc/manual/manual.xml                   |  2 +-
 nixos/doc/manual/md-to-db.sh                  |  8 ++++--
 .../release-notes/release-notes.chapter.md    | 22 +++++++++++++++
 .../manual/release-notes/release-notes.xml    | 27 -------------------
 6 files changed, 53 insertions(+), 31 deletions(-)
 create mode 100644 nixos/doc/manual/from_md/release-notes/release-notes.chapter.xml
 create mode 100644 nixos/doc/manual/release-notes/release-notes.chapter.md
 delete mode 100644 nixos/doc/manual/release-notes/release-notes.xml

diff --git a/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml b/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml
index a42067f4e995..079c80060576 100644
--- a/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml
+++ b/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml
@@ -1,4 +1,4 @@
-<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-writing-documentation">
+<chapter xmlns="http://docbook.org/ns/docbook"  xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" xml:id="sec-writing-documentation">
   <title>Writing NixOS Documentation</title>
   <para>
     As NixOS grows, so too does the need for a catalogue and explanation
diff --git a/nixos/doc/manual/from_md/release-notes/release-notes.chapter.xml b/nixos/doc/manual/from_md/release-notes/release-notes.chapter.xml
new file mode 100644
index 000000000000..381da264cce0
--- /dev/null
+++ b/nixos/doc/manual/from_md/release-notes/release-notes.chapter.xml
@@ -0,0 +1,23 @@
+<chapter xmlns="http://docbook.org/ns/docbook"  xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" xml:id="ch-release-notes">
+  <title>Release notes</title>
+  <para>
+    This section lists the release notes for each stable version of
+    NixOS and current unstable revision.
+  </para>
+  <xi:include href="rl-2111.section.xml" />
+  <xi:include href="rl-2105.section.xml" />
+  <xi:include href="rl-2009.section.xml" />
+  <xi:include href="rl-2003.section.xml" />
+  <xi:include href="rl-1909.section.xml" />
+  <xi:include href="rl-1903.section.xml" />
+  <xi:include href="rl-1809.section.xml" />
+  <xi:include href="rl-1803.section.xml" />
+  <xi:include href="rl-1709.section.xml" />
+  <xi:include href="rl-1703.section.xml" />
+  <xi:include href="rl-1609.section.xml" />
+  <xi:include href="rl-1603.section.xml" />
+  <xi:include href="rl-1509.section.xml" />
+  <xi:include href="rl-1412.section.xml" />
+  <xi:include href="rl-1404.section.xml" />
+  <xi:include href="rl-1310.section.xml" />
+</chapter>
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 158b3507a58e..17da26bc6854 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -20,5 +20,5 @@
                 xpointer="configuration-variable-list" />
  </appendix>
  <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
- <xi:include href="release-notes/release-notes.xml" />
+ <xi:include href="./from_md/release-notes/release-notes.chapter.xml" />
 </book>
diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
index 7949b42e8d81..c7a328b2295d 100755
--- a/nixos/doc/manual/md-to-db.sh
+++ b/nixos/doc/manual/md-to-db.sh
@@ -24,15 +24,19 @@ mapfile -t MD_FILES < <(find . -type f -regex '.*\.md$')
 for mf in ${MD_FILES[*]}; do
   if [ "${mf: -11}" == ".section.md" ]; then
     mkdir -p $(dirname "$OUT/$mf")
+    OUTFILE="$OUT/${mf%".section.md"}.section.xml"
     pandoc "$mf" "${pandoc_flags[@]}" \
-      -o "$OUT/${mf%".section.md"}.section.xml"
+      -o "$OUTFILE"
+    grep -q -m 1 "xi:include" "$OUTFILE" && sed -i 's|xmlns:xlink="http://www.w3.org/1999/xlink"| xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude"|' "$OUTFILE"
   fi
 
   if [ "${mf: -11}" == ".chapter.md" ]; then
     mkdir -p $(dirname "$OUT/$mf")
+    OUTFILE="$OUT/${mf%".chapter.md"}.chapter.xml"
     pandoc "$mf" "${pandoc_flags[@]}" \
       --top-level-division=chapter \
-      -o "$OUT/${mf%".chapter.md"}.chapter.xml"
+      -o "$OUTFILE"
+    grep -q -m 1 "xi:include" "$OUTFILE" && sed -i 's|xmlns:xlink="http://www.w3.org/1999/xlink"| xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude"|' "$OUTFILE"
   fi
 done
 
diff --git a/nixos/doc/manual/release-notes/release-notes.chapter.md b/nixos/doc/manual/release-notes/release-notes.chapter.md
new file mode 100644
index 000000000000..263b0b33a163
--- /dev/null
+++ b/nixos/doc/manual/release-notes/release-notes.chapter.md
@@ -0,0 +1,22 @@
+# Release notes {#ch-release-notes}
+
+This section lists the release notes for each stable version of NixOS and current unstable revision.
+
+```{=docbook}
+<xi:include href="rl-2111.section.xml" />
+<xi:include href="rl-2105.section.xml" />
+<xi:include href="rl-2009.section.xml" />
+<xi:include href="rl-2003.section.xml" />
+<xi:include href="rl-1909.section.xml" />
+<xi:include href="rl-1903.section.xml" />
+<xi:include href="rl-1809.section.xml" />
+<xi:include href="rl-1803.section.xml" />
+<xi:include href="rl-1709.section.xml" />
+<xi:include href="rl-1703.section.xml" />
+<xi:include href="rl-1609.section.xml" />
+<xi:include href="rl-1603.section.xml" />
+<xi:include href="rl-1509.section.xml" />
+<xi:include href="rl-1412.section.xml" />
+<xi:include href="rl-1404.section.xml" />
+<xi:include href="rl-1310.section.xml" />
+```
diff --git a/nixos/doc/manual/release-notes/release-notes.xml b/nixos/doc/manual/release-notes/release-notes.xml
deleted file mode 100644
index 74ca57850ea5..000000000000
--- a/nixos/doc/manual/release-notes/release-notes.xml
+++ /dev/null
@@ -1,27 +0,0 @@
-<appendix xmlns="http://docbook.org/ns/docbook"
-          xmlns:xlink="http://www.w3.org/1999/xlink"
-          xmlns:xi="http://www.w3.org/2001/XInclude"
-          version="5.0"
-          xml:id="ch-release-notes">
- <title>Release Notes</title>
- <para>
-  This section lists the release notes for each stable version of NixOS and
-  current unstable revision.
- </para>
- <xi:include href="../from_md/release-notes/rl-2111.section.xml" />
- <xi:include href="../from_md/release-notes/rl-2105.section.xml" />
- <xi:include href="../from_md/release-notes/rl-2009.section.xml" />
- <xi:include href="../from_md/release-notes/rl-2003.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1909.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1903.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1809.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1803.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1709.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1703.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1609.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1603.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1509.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1412.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1404.section.xml" />
- <xi:include href="../from_md/release-notes/rl-1310.section.xml" />
-</appendix>
