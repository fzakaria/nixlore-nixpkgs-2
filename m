From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Fri, 07 Oct 2022 08:08:29 +0000
Message-ID: <194035.rc989813471@nixpkgs.nixlore.dev>
In-Reply-To: <194035.rc989474448@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.rc989474448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r989813471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -323,7 +323,13 @@ rec {
>      escapeOptionPart = part:
>        let
>          escaped = lib.strings.escapeNixString part;
> -      in if escaped == "\"${part}\""
> +        isIdentifier = x: builtins.match "^[a-zA-z_][a-zA-Z0-9_'-]*$" x != null;

Admittedly I didn't bother to look and checked rnix-parser to see if I was missing some details about what identifiers can contain.

But you're right, I updated the code accordingly.
