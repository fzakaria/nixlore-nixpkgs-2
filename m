From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 14:59:34 +0000
Message-ID: <176146.rc889564838@nixpkgs.nixlore.dev>
In-Reply-To: <176146.rc889518086@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.rc889518086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r889564838
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,49 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +            continue
> +        if type(option['description']) != dict:
> +            continue
> +        if '_type' not in option['description']:
> +            continue
> +        if option['description']['_type'] != 'mdDoc':
> +            continue
> +        text = option['description']['text']

yes! this is only a proof of concept to see whether the approach is worth doing. all other docbook tags used by nixos docs and the remaining types of fragments will be added.
