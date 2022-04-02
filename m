From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man: prevent duplication of options
Date: Sat, 02 Apr 2022 16:32:28 +0000
Message-ID: <166509.c1086673415@nixpkgs.nixlore.dev>
In-Reply-To: <166509@nixpkgs.nixlore.dev>
References: <166509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166509#issuecomment-1086673415
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to move the id attribute to a separate link:
```patch
--- a/nixos/lib/make-options-doc/options-to-docbook.xsl
+++ b/nixos/lib/make-options-doc/options-to-docbook.xsl
@@ -22,11 +22,13 @@
         <xsl:for-each select="attrs">
           <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'), ':', '_'))" />
           <varlistentry>
-            <term xlink:href="#{$id}">
-              <xsl:attribute name="xml:id"><xsl:value-of select="$id"/></xsl:attribute>
-              <option>
-                <xsl:value-of select="attr[@name = 'name']/string/@value" />
-              </option>
+            <term>
+              <link xlink:href="#{$id}">
+                <xsl:attribute name="xml:id"><xsl:value-of select="$id"/></xsl:attribute>
+                <option>
+                  <xsl:value-of select="attr[@name = 'name']/string/@value" />
+                </option>
+              </link>
             </term>
 
             <listitem>
```
But that does not work either:

> Don't know what gentext to create for xref to: "link"

Forgot that `xref` can only link to certain elements.
