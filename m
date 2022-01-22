From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Sat, 22 Jan 2022 16:18:21 +0000
Message-ID: <155669.c1019301316@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1019301316
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I’m now getting a weird error when building the manual.

 (Click to expand) Abridged output of `make`
```none
…
./man-nixos-version.xml: OK
The component XML files aren't valid as subcomponents.

Trying the whole document just in case.

----

Doing a combined check...
from_md/development/option-declarations.section.xml:114: parser error : Opening and ending tag mismatch: name line 114 and quote
        <name>.</quote>.
                       ^
from_md/development/option-declarations.section.xml:115: parser error : Opening and ending tag mismatch: quote line 113 and para
      </para>
             ^
from_md/development/option-declarations.section.xml:157: parser error : Opening and ending tag mismatch: name line 157 and quote
          description <quote>The <name> package to use.</quote>. You can
                                                               ^
from_md/development/option-declarations.section.xml:160: parser error : Opening and ending tag mismatch: quote line 157 and para
        </para>
               ^
from_md/development/option-declarations.section.xml:321: parser error : Opening and ending tag mismatch: para line 155 and section
      </section>
                ^
from_md/development/option-declarations.section.xml:323: parser error : Opening and ending tag mismatch: para line 112 and section
  </section>
            ^
from_md/development/option-declarations.section.xml:325: parser error : Premature end of data in tag section line 100

^
from_md/development/writing-modules.chapter.xml:187: element include: XInclude error : could not load from_md/development/option-declarations.section.xml, and no fallback was found
./manual-combined.xml: Not valid:
Line 12168:
 12165	 };
 12166	}
 12167	</programlisting>
 12168	 <xi:include href="option-declarations.section.xml"/>
 12169	 <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-option-types">
 12170	 <title>Options Types</title>
 12171	 <para>
     error: element "xi:include" not 
    allowed here; expected the element 
    end-tag or element "address", "anchor", 
    "annotation", "bibliography", 
    "bibliolist", "blockquote", 
    "bridgehead", "calloutlist", "caution", 
    "classsynopsis", "cmdsynopsis", 
    "constraintdef", "constructorsynopsis", 
    "destructorsynopsis", "epigraph", 
    "equation", "example", "fieldsynopsis", 
    "figure", "formalpara", "funcsynopsis", 
    "glossary", "glosslist", "important", 
    "index", "indexterm", 
    "informalequation", "informalexample", 
    "informalfigure", "informaltable", 
    "itemizedlist", "literallayout", 
    "mediaobject", "methodsynopsis", 
    "msgset", "note", "orderedlist", 
    "para", "procedure", "productionset", 
    "programlisting", "programlistingco", 
    "qandaset", "refentry", "remark", 
    "revhistory", "screen", "screenco", 
    "screenshot", "sect1", "section", 
    "segmentedlist", "sidebar", "simpara", 
    "simplelist", "simplesect", "synopsis", 
    "table", "task", "tip", "toc", 
    "variablelist" or "warning"
```
