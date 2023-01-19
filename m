From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Thu, 19 Jan 2023 21:34:56 +0000
Message-ID: <211598.rc1081890902@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1081890902
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -91,11 +91,11 @@ def link(self, link, text=None, title=None):
>      def list(self, text, ordered, level, start=None):
>          if ordered:
>              raise NotImplementedError("ordered lists not supported yet")
> -        return f"<itemizedlist>\n{text}\n</itemizedlist>"
> +        return f"<para><itemizedlist>\n{text}\n</itemizedlist></para>"
>      def list_item(self, text, level):
> -        return f"<listitem><para>{text}</para></listitem>\n"
> +        return f"<listitem>{text}</listitem>\n"

How do we ensure the content is a valid child? The DocBook model does not allow text elements directly inside [`listitem`](https://tdg.docbook.org/tdg/5.1/listitem.html) and I assume Markdown parser will only insert paragraphs when there are multiple paragraphs in the list item or there are blank lines between the list items.
