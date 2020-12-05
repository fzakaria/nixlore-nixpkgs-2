From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/gnome: Port to Markdown
Date: Sat, 05 Dec 2020 08:26:42 +0000
Message-ID: <105284.r545498271@nixpkgs.nixlore.dev>
In-Reply-To: <105284@nixpkgs.nixlore.dev>
References: <105284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105284#pullrequestreview-545498271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff of the generated HTML looks acceptable to me now. It entails the following:

* Semantic literals have been replaced by non-specific backtick code element.
* Inline anchors are now placed next to the span they are attached to, instead of adding `id` attribute to the span itself. I might open a pandoc PR to correct this but it works fine as is.
* Anchors for paragraphs/list items are now inline anchors at their beginning, since Pandoc’s Markdown currently does not allow attaching `id`s to paragraphs or list items.
* When building EPUB, there is the following warning `Xref is only supported to listitems in an orderedlist: ssec-gnome-hooks-gdk-pixbuf`.
* The definition list has been replaced by headings as described above.
