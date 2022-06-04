From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 11:58:29 +0000
Message-ID: <176146.rc889522016@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r889522016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,49 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +        elif node['type'] == 'link':
> +            if node['link'][0:1] == '#':
> +                attr = "linkend"
> +                link = node['link'][1:]
> +            else:
> +                attr = "xlink:href"
> +                link = escape(node['link'])
> +            return f"<link {attr}=\"{link}\">{''.join(map(apply, node['children']))}</link>"

[`escape`](https://docs.python.org/3/library/xml.sax.utils.html#xml.sax.saxutils.escape) is only for element bodies, not attributes. You would need to use [`quoteattr`](https://docs.python.org/3/library/xml.sax.utils.html#xml.sax.saxutils.quoteattr). Also escape `link` in both branches.
