From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add more ways to map over/to attrsets
Date: Thu, 10 Aug 2023 01:13:09 +0000
Message-ID: <197004.rc1289414357@nixpkgs.nixlore.dev>
In-Reply-To: <197004.rc1278591220@nixpkgs.nixlore.dev>
References: <197004@nixpkgs.nixlore.dev> <197004.rc1278591220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197004#discussion_r1289414357
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -518,6 +518,27 @@ rec {
> [...]
> +  imapAttrs = f: set:
> +    listToAttrs (imap0 (i: attr: nameValuePair attr (f i attr set.${attr})) (attrNames set));
> +
> +  /* Like mapAttrs', but additionally taking a variable that
> +     will be automatically incremented, starting from 0.
> +
> +     Example:
> +       imapAttrs' (i: name: value: nameValuePair "${name}${toString i}" value + i)

they apply f in different places, see the examples:

`imapAttrs` has a built in nameValuePair, calling f on just the value, you can't change the names from the input attrset.
`imapAttrs'` wants a function that provides a nameValuePair, so you can modify both the name and the value of the input attrset.
