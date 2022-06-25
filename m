From: "Christian Burger" <christian@krikkel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: merging and updating information on how to contribute
Date: Sat, 25 Jun 2022 21:01:03 +0000
Message-ID: <179090.patch.6ee136e0c70e@nixpkgs.nixlore.dev>
In-Reply-To: <179090@nixpkgs.nixlore.dev>
References: <179090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179090/commits/6ee136e0c70e6ae0b0a1f143becad5611c141a96
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged two chapters about contributing to the NixOS documentation: 69. and 72.
And updated the instructions to incorporate the ongoing switch to CommonMark.
---
 .../contributing-to-this-manual.chapter.md    |  99 ++++++++++
 nixos/doc/manual/development/development.xml  |   1 -
 .../writing-documentation.chapter.md          |  93 ---------
 .../contributing-to-this-manual.chapter.xml   | 178 ++++++++++++++++--
 nixos/doc/manual/manual.xml                   |   2 +-
 5 files changed, 264 insertions(+), 109 deletions(-)
 delete mode 100644 nixos/doc/manual/development/writing-documentation.chapter.md

diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index 26813d1042d6..0772cf075370 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -1,6 +1,97 @@
 # Contributing to this manual {#chap-contributing}
 
+::: {.warning}
+Do not edit the XML files in `./from_md/`!
+
+The backend system generating the documentation is in the process of switching
+from DocBook XML to CommonMark, a flavor of Markdown
+(see [RFC0072](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md)).
+:::
+
+As NixOS grows, so too does the need for a catalogue and explanation of its
+extensive functionality. Collecting pertinent information from disparate sources
+and presenting it in an accessible style would be a worthy contribution to the
+project.
+
+## Directory structure of the manual {#sec-writing-docs-structure-of-the-manual}
+
 The DocBook and CommonMark sources of NixOS' manual are in the [nixos/doc/manual](https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual) subdirectory of the [Nixpkgs](https://github.com/NixOS/nixpkgs) repository.
+At the moment of writing, most of the documentation is written in CommonMark and
+DocBook is used as the glue between the various CommonMark files containing
+chapters and sections.
+
+The documentation as a whole is split into multiple parts, split into chapters
+with subchapters, which again are split into sections. Each part has its own
+subdirectory containing the CommonMark files of its chapters and sections and
+one DocBook XML file gluing the CommonMark files together. The only exception
+is this chapter on contributing; it remains in the root folder of the manual.
+
+The file structure is mirrored in the automatically generated table of contents,
+though sections are excluded from the table of content.
+
+## Editing CommonMark {#sec-writing-docs-editing-commonmark}
+
+Please refer to the website of [CommonMark](https://commonmark.org/) for an
+introduction into the CommonMark language.
+
+## Creating a topic file {#sec-writing-docs-creating-a-topic}
+
+You can use an existing topic as a basis for the new topic or create a
+topic from scratch.
+
+Keep the following guidelines in mind when you create and add a topic:
+
+-   Store the topic file in the same directory as the `part` to which it
+    belongs.
+
+-   If you include multiple words in the file name, separate the words
+    with a dash. For example: `ipv6-config.md` (or `ipv6-config.xml`
+    when using `meta.doc`).
+
+-   If the topic is about configuring a NixOS module, then the documentation
+    file can be stored alongside the module definition `nix` file. The file can
+    be automatically included in the manual by using the `meta.doc` attribute.
+    See [](#sec-meta-attributes) This part of the documentation has to be
+    written in DocBook XML as this feature has not transitioned to CommonMark,
+    yet.
+
+-   Determine whether your topic is a chapter, subchapter or a section. Chapters
+    get a `.chapter.md` suffix, subchapters are part of the chapter file and
+    sections get their separate `.section.md` file.
+
+## Adding a topic file to the book {#sec-writing-docs-adding-a-topic}
+
+:::{.warning}
+Even though you created a `.md` file in the previous step, all references to a
+topic file are to the corresponding `.xml` files, which are automatically
+generated as shown in [](#sec-writing-docs-building-the-manual).
+:::
+
+If you created a chapter, open the DocBook XML file in the subdirectory of the
+part it belongs to.
+
+Here we add the chapter "Foo" in `some-part/foo.chapter.md` to the part
+"Some Part" in `some-part/some-part.xml`:
+
+```
+ <xi:include href="../from_md/some-part/foo.chapter.xml" />
+```
+
+If you created a section, you add the file to the chapter's `.md` file in the
+same directory. Keep in mind, that a section is a direct descendant of a
+subchapter (indicated by `##` in the chapter file), not a chapter (indicated by
+`#`).
+
+Here we add the section "Bar" in `some-part/bar.section.md` to the chapter "Foo"
+in `some-part/foo.chapter.md`:
+
+````
+```{=docbook}
+<xi:include href="bar.section.xml" />
+```
+````
+
+## Building the manual {#sec-writing-docs-building-the-manual}
 
 You can quickly check your edits with the following:
 
@@ -11,3 +102,11 @@ $ nix-build nixos/release.nix -A manual.x86_64-linux
 ```
 
 If the build succeeds, the manual will be in `./result/share/doc/nixos/index.html`.
+
+## Publishing your changes {#sec-writing-docs-publishing-your-changes}
+
+Once you are done making modifications to the manual, it is important to build
+it one last time before committing and reviewing that your changes to the final
+product were incorporated as you intended. Please regard
+[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
+in [Nixpkgs](https://github.com/NixOS/nixpkgs) before creating a Pull Request.
diff --git a/nixos/doc/manual/development/development.xml b/nixos/doc/manual/development/development.xml
index 624ee3931659..729f59e476d2 100644
--- a/nixos/doc/manual/development/development.xml
+++ b/nixos/doc/manual/development/development.xml
@@ -13,7 +13,6 @@
  <xi:include href="../from_md/development/writing-modules.chapter.xml" />
  <xi:include href="../from_md/development/building-parts.chapter.xml" />
  <xi:include href="../from_md/development/what-happens-during-a-system-switch.chapter.xml" />
- <xi:include href="../from_md/development/writing-documentation.chapter.xml" />
  <xi:include href="../from_md/development/nixos-tests.chapter.xml" />
  <xi:include href="../from_md/development/testing-installer.chapter.xml" />
 </part>
diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
deleted file mode 100644
index 7c29f600d701..000000000000
--- a/nixos/doc/manual/development/writing-documentation.chapter.md
+++ /dev/null
@@ -1,93 +0,0 @@
-# Writing NixOS Documentation {#sec-writing-documentation}
-
-As NixOS grows, so too does the need for a catalogue and explanation of
-its extensive functionality. Collecting pertinent information from
-disparate sources and presenting it in an accessible style would be a
-worthy contribution to the project.
-
-## Building the Manual {#sec-writing-docs-building-the-manual}
-
-The DocBook sources of the [](#book-nixos-manual) are in the
-[`nixos/doc/manual`](https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual)
-subdirectory of the Nixpkgs repository.
-
-You can quickly validate your edits with `make`:
-
-```ShellSession
-$ cd /path/to/nixpkgs/nixos/doc/manual
-$ nix-shell
-nix-shell$ make
-```
-
-Once you are done making modifications to the manual, it\'s important to
-build it before committing. You can do that as follows:
-
-```ShellSession
-nix-build nixos/release.nix -A manual.x86_64-linux
-```
-
-When this command successfully finishes, it will tell you where the
-manual got generated. The HTML will be accessible through the `result`
-symlink at `./result/share/doc/nixos/index.html`.
-
-## Editing DocBook XML {#sec-writing-docs-editing-docbook-xml}
-
-For general information on how to write in DocBook, see [DocBook 5: The
-Definitive Guide](http://www.docbook.org/tdg5/en/html/docbook.html).
-
-Emacs nXML Mode is very helpful for editing DocBook XML because it
-validates the document as you write, and precisely locates errors. To
-use it, see [](#sec-emacs-docbook-xml).
-
-[Pandoc](http://pandoc.org) can generate DocBook XML from a multitude of
-formats, which makes a good starting point. Here is an example of Pandoc
-invocation to convert GitHub-Flavoured MarkDown to DocBook 5 XML:
-
-```ShellSession
-pandoc -f markdown_github -t docbook5 docs.md -o my-section.md
-```
-
-Pandoc can also quickly convert a single `section.xml` to HTML, which is
-helpful when drafting.
-
-Sometimes writing valid DocBook is simply too difficult. In this case,
-submit your documentation updates in a [GitHub
-Issue](https://github.com/NixOS/nixpkgs/issues/new) and someone will
-handle the conversion to XML for you.
-
-## Creating a Topic {#sec-writing-docs-creating-a-topic}
-
-You can use an existing topic as a basis for the new topic or create a
-topic from scratch.
-
-Keep the following guidelines in mind when you create and add a topic:
-
--   The NixOS [`book`](http://www.docbook.org/tdg5/en/html/book.html)
-    element is in `nixos/doc/manual/manual.xml`. It includes several
-    [`parts`](http://www.docbook.org/tdg5/en/html/book.html) which are in
-    subdirectories.
-
--   Store the topic file in the same directory as the `part` to which it
-    belongs. If your topic is about configuring a NixOS module, then the
-    XML file can be stored alongside the module definition `nix` file.
-
--   If you include multiple words in the file name, separate the words
-    with a dash. For example: `ipv6-config.xml`.
-
--   Make sure that the `xml:id` value is unique. You can use abbreviations
-    if the ID is too long. For example: `nixos-config`.
-
--   Determine whether your topic is a chapter or a section. If you are
-    unsure, open an existing topic file and check whether the main
-    element is chapter or section.
-
-## Adding a Topic to the Book {#sec-writing-docs-adding-a-topic}
-
-Open the parent XML file and add an `xi:include` element to the list of
-chapters with the file name of the topic that you created. If you
-created a `section`, you add the file to the `chapter` file. If you created
-a `chapter`, you add the file to the `part` file.
-
-If the topic is about configuring a NixOS module, it can be
-automatically included in the manual by using the `meta.doc` attribute.
-See [](#sec-meta-attributes) for an explanation.
diff --git a/nixos/doc/manual/from_md/contributing-to-this-manual.chapter.xml b/nixos/doc/manual/from_md/contributing-to-this-manual.chapter.xml
index a9b0c6a5eefa..a0af5682169a 100644
--- a/nixos/doc/manual/from_md/contributing-to-this-manual.chapter.xml
+++ b/nixos/doc/manual/from_md/contributing-to-this-manual.chapter.xml
@@ -1,22 +1,172 @@
-<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="chap-contributing">
+<chapter xmlns="http://docbook.org/ns/docbook"  xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" xml:id="chap-contributing">
   <title>Contributing to this manual</title>
+  <warning>
+    <para>
+      Do not edit the XML files in <literal>./from_md/</literal>!
+    </para>
+    <para>
+      The backend system generating the documentation is in the process
+      of switching from DocBook XML to CommonMark, a flavor of Markdown
+      (see
+      <link xlink:href="https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md">RFC0072</link>).
+    </para>
+  </warning>
   <para>
-    The DocBook and CommonMark sources of NixOS’ manual are in the
-    <link xlink:href="https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual">nixos/doc/manual</link>
-    subdirectory of the
-    <link xlink:href="https://github.com/NixOS/nixpkgs">Nixpkgs</link>
-    repository.
+    As NixOS grows, so too does the need for a catalogue and explanation
+    of its extensive functionality. Collecting pertinent information
+    from disparate sources and presenting it in an accessible style
+    would be a worthy contribution to the project.
   </para>
-  <para>
-    You can quickly check your edits with the following:
-  </para>
-  <programlisting>
+  <section xml:id="sec-writing-docs-structure-of-the-manual">
+    <title>Directory structure of the manual</title>
+    <para>
+      The DocBook and CommonMark sources of NixOS’ manual are in the
+      <link xlink:href="https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual">nixos/doc/manual</link>
+      subdirectory of the
+      <link xlink:href="https://github.com/NixOS/nixpkgs">Nixpkgs</link>
+      repository. At the moment of writing, most of the documentation is
+      written in CommonMark and DocBook is used as the glue between the
+      various CommonMark files containing chapters and sections.
+    </para>
+    <para>
+      The documentation as a whole is split into multiple parts, split
+      into chapters with subchapters, which again are split into
+      sections. Each part has its own subdirectory containing the
+      CommonMark files of its chapters and sections and one DocBook XML
+      file gluing the CommonMark files together. The only exception is
+      this chapter on contributing; it remains in the root folder of the
+      manual.
+    </para>
+    <para>
+      The file structure is mirrored in the automatically generated
+      table of contents, though sections are excluded from the table of
+      content.
+    </para>
+  </section>
+  <section xml:id="sec-writing-docs-editing-commonmark">
+    <title>Editing CommonMark</title>
+    <para>
+      Please refer to the website of
+      <link xlink:href="https://commonmark.org/">CommonMark</link> for
+      an introduction into the CommonMark language.
+    </para>
+  </section>
+  <section xml:id="sec-writing-docs-creating-a-topic">
+    <title>Creating a topic file</title>
+    <para>
+      You can use an existing topic as a basis for the new topic or
+      create a topic from scratch.
+    </para>
+    <para>
+      Keep the following guidelines in mind when you create and add a
+      topic:
+    </para>
+    <itemizedlist>
+      <listitem>
+        <para>
+          Store the topic file in the same directory as the
+          <literal>part</literal> to which it belongs.
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          If you include multiple words in the file name, separate the
+          words with a dash. For example:
+          <literal>ipv6-config.md</literal> (or
+          <literal>ipv6-config.xml</literal> when using
+          <literal>meta.doc</literal>).
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          If the topic is about configuring a NixOS module, then the
+          documentation file can be stored alongside the module
+          definition <literal>nix</literal> file. The file can be
+          automatically included in the manual by using the
+          <literal>meta.doc</literal> attribute. See
+          <xref linkend="sec-meta-attributes" /> This part of the
+          documentation has to be written in DocBook XML as this feature
+          has not transitioned to CommonMark, yet.
+        </para>
+      </listitem>
+      <listitem>
+        <para>
+          Determine whether your topic is a chapter, subchapter or a
+          section. Chapters get a <literal>.chapter.md</literal> suffix,
+          subchapters are part of the chapter file and sections get
+          their separate <literal>.section.md</literal> file.
+        </para>
+      </listitem>
+    </itemizedlist>
+  </section>
+  <section xml:id="sec-writing-docs-adding-a-topic">
+    <title>Adding a topic file to the book</title>
+    <warning>
+      <para>
+        Even though you created a <literal>.md</literal> file in the
+        previous step, all references to a topic file are to the
+        corresponding <literal>.xml</literal> files, which are
+        automatically generated as shown in
+        <xref linkend="sec-writing-docs-building-the-manual" />.
+      </para>
+    </warning>
+    <para>
+      If you created a chapter, open the DocBook XML file in the
+      subdirectory of the part it belongs to.
+    </para>
+    <para>
+      Here we add the chapter <quote>Foo</quote> in
+      <literal>some-part/foo.chapter.md</literal> to the part
+      <quote>Some Part</quote> in
+      <literal>some-part/some-part.xml</literal>:
+    </para>
+    <programlisting>
+ &lt;xi:include href=&quot;../from_md/some-part/foo.chapter.xml&quot; /&gt;
+</programlisting>
+    <para>
+      If you created a section, you add the file to the chapter’s
+      <literal>.md</literal> file in the same directory. Keep in mind,
+      that a section is a direct descendant of a subchapter (indicated
+      by <literal>##</literal> in the chapter file), not a chapter
+      (indicated by <literal>#</literal>).
+    </para>
+    <para>
+      Here we add the section <quote>Bar</quote> in
+      <literal>some-part/bar.section.md</literal> to the chapter
+      <quote>Foo</quote> in <literal>some-part/foo.chapter.md</literal>:
+    </para>
+    <programlisting>
+```{=docbook}
+&lt;xi:include href=&quot;bar.section.xml&quot; /&gt;
+```
+</programlisting>
+  </section>
+  <section xml:id="sec-writing-docs-building-the-manual">
+    <title>Building the manual</title>
+    <para>
+      You can quickly check your edits with the following:
+    </para>
+    <programlisting>
 $ cd /path/to/nixpkgs
 $ ./nixos/doc/manual/md-to-db.sh
 $ nix-build nixos/release.nix -A manual.x86_64-linux
 </programlisting>
-  <para>
-    If the build succeeds, the manual will be in
-    <literal>./result/share/doc/nixos/index.html</literal>.
-  </para>
+    <para>
+      If the build succeeds, the manual will be in
+      <literal>./result/share/doc/nixos/index.html</literal>.
+    </para>
+  </section>
+  <section xml:id="sec-writing-docs-publishing-your-changes">
+    <title>Publishing your changes</title>
+    <para>
+      Once you are done making modifications to the manual, it is
+      important to build it one last time before committing and
+      reviewing that your changes to the final product were incorporated
+      as you intended. Please regard
+      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md">CONTRIBUTING.md</link>
+      in
+      <link xlink:href="https://github.com/NixOS/nixpkgs">Nixpkgs</link>
+      before creating a Pull Request.
+    </para>
+  </section>
 </chapter>
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 158b3507a58e..d2ae3cb64c8a 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -14,11 +14,11 @@
  <xi:include href="administration/running.xml" />
 <!-- <xi:include href="userconfiguration.xml" /> -->
  <xi:include href="development/development.xml" />
+ <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
  <appendix xml:id="ch-options">
   <title>Configuration Options</title>
   <xi:include href="./generated/options-db.xml"
                 xpointer="configuration-variable-list" />
  </appendix>
- <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
  <xi:include href="release-notes/release-notes.xml" />
 </book>
