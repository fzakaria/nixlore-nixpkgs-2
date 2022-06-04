From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 11:55:21 +0000
Message-ID: <176146.rc889521768@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r889521768
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,49 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +        if node['type'] == 'paragraph':
> +            return "".join(map(apply, node['children']))
> +        elif node['type'] == 'text':
> +            return escape(node['text'])
> +        elif node['type'] == 'codespan':
> +            return f"<literal>{escape(node['text'])}</literal>"
> +        elif node['type'] == 'block_code':
> +            return f"<programlisting>{escape(node['text'])}</programlisting>"

Would be nice to include the [`language` attribute](https://tdg.docbook.org/tdg/5.1/programlisting.html#element.db.programlisting.5.4).
