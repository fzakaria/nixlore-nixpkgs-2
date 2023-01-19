From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/make-options-doc: make whitespace more md-compatible
Date: Thu, 19 Jan 2023 15:35:35 +0000
Message-ID: <211598.patch.83db56f40dfb@nixpkgs.nixlore.dev>
In-Reply-To: <211598@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598/commits/83db56f40dfb143443c78b4611ed159b9769e731
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

markdown-it-py creates different whitespace leaders/trailers than are
currently emitted, and when we convert examples and defaults to render
via markdown the spacing will change too. this has no effect on rendered
output.
---
 nixos/lib/make-options-doc/mergeJSON.py           | 2 +-
 nixos/lib/make-options-doc/options-to-docbook.xsl | 9 ++++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index 0cc357415bf2..46548237db8e 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -73,7 +73,7 @@ class Renderer(mistune.renderers.BaseRenderer):
         return f"<literal>{escape(text)}</literal>"
     def block_code(self, text, info=None):
         info = f" language={quoteattr(info)}" if info is not None else ""
-        return f"<programlisting{info}>\n{escape(text)}</programlisting>"
+        return f"<programlisting{info}>{escape(text)}</programlisting>"
     def link(self, link, text=None, title=None):
         tag = "link"
         if link[0:1] == '#':
diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
index ac49659c681f..39d34fb8633c 100644
--- a/nixos/lib/make-options-doc/options-to-docbook.xsl
+++ b/nixos/lib/make-options-doc/options-to-docbook.xsl
@@ -75,7 +75,8 @@
               <xsl:if test="attr[@name = 'default']">
                 <para>
                   <emphasis>Default:</emphasis>
-                  <xsl:text> </xsl:text>
+                  <xsl:text>
+</xsl:text>
                   <xsl:apply-templates select="attr[@name = 'default']/*" mode="top" />
                 </para>
               </xsl:if>
@@ -83,7 +84,8 @@
               <xsl:if test="attr[@name = 'example']">
                 <para>
                   <emphasis>Example:</emphasis>
-                  <xsl:text> </xsl:text>
+                  <xsl:text>
+</xsl:text>
                   <xsl:apply-templates select="attr[@name = 'example']/*" mode="top" />
                 </para>
               </xsl:if>
@@ -124,7 +126,8 @@
   <xsl:template match="attrs[attr[@name = '_type' and string[@value = 'literalExpression']]]" mode = "top">
     <xsl:choose>
       <xsl:when test="contains(attr[@name = 'text']/string/@value, '&#010;')">
-        <programlisting><xsl:value-of select="attr[@name = 'text']/string/@value" /></programlisting>
+        <programlisting><xsl:value-of select="attr[@name = 'text']/string/@value" /><xsl:text>
+</xsl:text></programlisting>
       </xsl:when>
       <xsl:otherwise>
         <literal><xsl:value-of select="attr[@name = 'text']/string/@value" /></literal>
