From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add more ways to map over/to attrsets
Date: Sun, 30 Jul 2023 16:49:53 +0000
Message-ID: <197004.rc1278591220@nixpkgs.nixlore.dev>
In-Reply-To: <197004.patch.5f0406503f04@nixpkgs.nixlore.dev>
References: <197004@nixpkgs.nixlore.dev> <197004.patch.5f0406503f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197004#discussion_r1278591220
X-GitHub-Login: doronbehar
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

Both functions have the same signature? If so, what is the difference between them?
