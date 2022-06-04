From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 11:16:38 +0000
Message-ID: <176146.rc889518603@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r889518603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,49 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +            continue
> +        if option['description']['_type'] != 'mdDoc':
> +            continue
> +        text = option['description']['text']
> +        ast = mistune.markdown(text, renderer='ast')
> +        # pass the double line break for postprocess-option-descriptions.xsl.
> +        # also keep trailing spaces so we can diff the generated XML to check for
> +        # conversion bugs.

Diffing seems like a good idea.

Instead of trying to match every quirk, we can choose to canonicalize both inputs to the diff. We'll need something like that for `<filename>` anyway.
