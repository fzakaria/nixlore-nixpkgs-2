From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: Explain how to link to options in the manual
Date: Sat, 31 Oct 2020 20:16:43 +0000
Message-ID: <102246.c719982928@nixpkgs.nixlore.dev>
In-Reply-To: <102246@nixpkgs.nixlore.dev>
References: <102246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102246#issuecomment-719982928
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DocBook elements have semantic definitions but not really a prescribed rendering. You can read their definitions in the DocBook documentation:

- https://tdg.docbook.org/tdg/5.0/literal.html
- https://tdg.docbook.org/tdg/5.0/option.html
- https://tdg.docbook.org/tdg/5.0/varname.html

Yeah, according to the specification `<option>` is for command options and we are overloading the meaning. I guess `<varname>` is the most correct choice but `<option>` sounds a lot nicer so it gets used most often :woman_shrugging:

In the default stylesheet we use for rendering DocBook to HTML, the elements are simply rendered as ``` or something similar, with `class` attribute to distinguish them for styling with `CSS`. If we want links, we need to add them separately.

We render the Options appendix as [`<variablelist>`](https://tdg.docbook.org/tdg/5.0/variablelist.html). Each entry is assigned an [`xml:id`](https://www.w3.org/TR/xml-id/) generated from its name like this:

https://github.com/NixOS/nixpkgs/blob/eaaf9254aafe298dbb9168ac051738a820f644a6/nixos/lib/make-options-doc/options-to-docbook.xsl#L23

The ID then can be used across the whole document by either:

* adding [`xlink:href="#opt-foo"`](https://www.w3.org/TR/xlink/#link-locators) attribute to any element – this will turn it into a link
* using [`<xref linkend="opt-foo" />`](https://tdg.docbook.org/tdg/5.0/xref.html) – this will create a link with automatically generated label based on the target (often used for chapters but will work for [`<varlistentry>`](https://tdg.docbook.org/tdg/5.0/varlistentry.html) too)

There are [other options](http://www.sagehill.net/docbookxsl/Db5Tools.html#Db5LinkExamples) for linking, including a cross-document linking using [`olink`](http://www.sagehill.net/docbookxsl/Olinking.html) but the two options above are the most relevant.

We could also add a rule to the stylesheet, that would linkify all `<option>`s that contain a string matching an existing NixOS option. Not sure how it would affect performance, though. A custom element would be easier in that regard since we could just replace it with `<xref />` without any set up.

With the impending ~~doom~~ port to CommonMark, I am not sure if it is worth it to spend any time on this, though.
