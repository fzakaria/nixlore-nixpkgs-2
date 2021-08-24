From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 07:57:04 +0000
Message-ID: <135494.rc694596072@nixpkgs.nixlore.dev>
In-Reply-To: <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev> <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#discussion_r694596072
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -40,13 +42,13 @@ rec {
> [...]
> -
> +    let
> +      len = length attrPath;
> +      checkDepth = n: attr:
> +        if n == len
> +        then true
> +        else attr ? ${elemAt attrPath n} && checkDepth (n + 1) attr.${elemAt attrPath n};
> +    in checkDepth 0 e;

Same applies here.
