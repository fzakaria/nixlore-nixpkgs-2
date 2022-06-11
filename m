From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 11 Jun 2022 00:57:23 +0000
Message-ID: <176146.rc894955975@nixpkgs.nixlore.dev>
In-Reply-To: <176146.rc894954957@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.rc894954957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r894955975
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,138 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +            return f"<emphasis role=\"strong\">{text}</emphasis>"
> +        def admonition(self, text, kind):
> +            if kind not in admonitions:
> +                raise NotImplementedError(f"admonition {kind} not supported yet")
> +            tag = admonitions[kind]
> +            # we don't keep whitespace here because usually we'll contain only
> +            # a single paragraph and the original docbook string is no longer
> +            # available to restore the trailer.

trailing whitespace that is not rendered. we keep trailing whitespace at the end of a description to make diffing `options.xml` before and after a migration easier, but that isn't possible here. apart from that there is not reason to care about whitespace and if we use a different diffing process we can also remove this whitespace handling entirely.
