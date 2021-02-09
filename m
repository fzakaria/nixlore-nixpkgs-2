From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 09 Feb 2021 00:57:56 +0000
Message-ID: <112095.c775572485@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-775572485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual fails in `qt.section.xml`:
```
languages-frameworks/qt.section.xml:36: parser error : Specification mandates value for attribute id
      nativeBuildInputs = [ wrapQtAppsHook ]; <co xml:id'qt-default-nix-co-2' />
                                                        ^
languages-frameworks/qt.section.xml:36: parser error : attributes construct error
      nativeBuildInputs = [ wrapQtAppsHook ]; <co xml:id'qt-default-nix-co-2' />
                                                        ^
languages-frameworks/qt.section.xml:36: parser error : Couldn't find end of Start Tag co line 36
      nativeBuildInputs = [ wrapQtAppsHook ]; <co xml:id'qt-default-nix-co-2' />
                                                        ^
languages-frameworks/qt.section.xml:49: parser error : Unescaped '<' not allowed in attributes values
        <para>
        ^
languages-frameworks/qt.section.xml:49: parser error : attributes construct error
        <para>
        ^
languages-frameworks/qt.section.xml:49: parser error : Couldn't find end of Start Tag callout line 48
        <para>
        ^
languages-frameworks/qt.section.xml:54: parser error : Opening and ending tag mismatch: calloutlist line 1 and callout
      </callout>
                ^
languages-frameworks/qt.section.xml:55: parser error : Opening and ending tag mismatch: section line 1 and calloutlist
     </calloutlist>
                   ^
languages-frameworks/qt.section.xml:57: parser error : Extra content at the end of the document
  <section xml:id="qt-runtime-dependencies">
  ^
languages-frameworks/index.xml:28: element include: XInclude error : could not load languages-frameworks/qt.section.xml, and no fallback was found
jing doc-support/result/docbook.rng manual-full.xml
/build/doc/manual-full.xml:20671:37: error: element "xi:include" not allowed here; expected the element end-tag or element "bibliography", "glossary", "index", "section", "simplesect" or "toc"
make: *** [Makefile:29: validate] Error 1
builder for '/nix/store/ki0jxvs7mxy0hgycqd51wknvdfzs2xlq-nixpkgs-manual.drv' failed with exit code 2
```
5590e365e4775f138610b1036a75f8886921843e https://github.com/NixOS/nixpkgs/pull/108888 @ttuegel

Missing a `=` AFAICT. Fixed in https://github.com/NixOS/nixpkgs/pull/112095/commits/e95bf384292f15ece90ec423faa019f5d3d21e51.
