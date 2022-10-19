From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible conversion of the nixpkgs manual from docbook to mdbook
Date: Wed, 19 Oct 2022 02:07:59 +0000
Message-ID: <156309.c1283287116@nixpkgs.nixlore.dev>
In-Reply-To: <156309@nixpkgs.nixlore.dev>
References: <156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156309#issuecomment-1283287116
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CSS that makes the monolithic file's injected table of contents more accessible is all that would be needed. I personally find it easier to search and navigate as is--especially from a TUI browser.

However this option is so far from perfect...

As mdBook adheres to CommonMark there is so many features missing for robust documentation:

* admonitions (support in Nix's docs currently through one of the CommonMark RFCs, but not mdBook)
* attribution for blockquotes
* figures for diagrams
* easy ability to add attributes to elements (such as `<img src width height>`) which leads to writing inline HTML which loses portability to non-HTML targets (such as manpages)
* no ability to offset headings when doing imports (`#include` custom to mdBook) leading to `<h1>` followed by `<h1>` or needing to care about the heading level in the separate document negating it's usefulness as a separate document
* document metadata requires a nonstandard sidecar TOML file (author, license, copyright, title, keywords, etc.) instead of it being embedded into the document

Most of these issue are or could be fixed up by the tool and pulling in custom preprocessors, but now the documentation is not be nonportable and tied to a specific tool instead of just following a specification that provides the ability to do rich documents--resulting in writers needing to know about the quirks of Nix's documentation. Documents can't even be rendered properly on this Git forge:

* See the `{#id}` syntax currently in any [random](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/trivial-builders.chapter.md) document
* See the CommonMark option for a `{.note}` admonition ([example](https://github.com/NixOS/nixpkgs/blob/master/doc/functions/generators.section.md)).

mdBook's docs here have issues:

* overuse of bold assuming because they don't have access to the admonition RFC ([one of which](https://rust-lang.github.io/mdBook/for_developers/backends.html) breaks the HTML semantics for a `<blockquote>` which is reserved for quoting text)
* syntax highlighting requires JavaScript (supplied highlight.js doesn't even support Nix)
* using `` instead of sections numbers or CSS `counter`

I don't want to see documentation quality go down and littered with tool-specific hacks due to limitations and fragmentation of conflicting Markdown specification. If anything, I'd like to see documentation move *away* from Markdown to something that could support richer experience for readers like AsciiDoc, reStructuredText, et.al. that are portable and can render fine an any code forge or through any other tool trying to consume the document.
