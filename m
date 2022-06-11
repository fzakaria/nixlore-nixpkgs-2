From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 11 Jun 2022 01:03:29 +0000
Message-ID: <176146.rc894956748@nixpkgs.nixlore.dev>
In-Reply-To: <176146.rc894951763@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.rc894951763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r894956748
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,138 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +                def not_supported(children, **kwargs):
> +                    raise NotImplementedError("md node not supported yet", name, children, **kwargs)
> +                return not_supported
> +
> +        def text(self, text):
> +            return escape(text)
> +        def paragraph(self, text):
> +            return text + "\n\n"

not sure we understand what you mean. there aren't any "outer" paragraphs as such, the docbook `description` is pasted into a `<para>` element in https://github.com/NixOS/nixpkgs/blob/e0e9109c12eaee527fbae2e7ac3d6b79588b26d3/nixos/lib/make-options-doc/options-to-docbook.xsl#L55. the postprocessing you linked artifically splits that wrapper parapgraph at markdown paragraph boundaries by turning the description into a technically-invalid xml fragment.

as for skipping the preprocessing: don't think that's feasible unless we convert *all* options that use markdown paragraph separation at the same time as well.
