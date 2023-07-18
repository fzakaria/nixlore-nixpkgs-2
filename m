From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 16:37:49 +0000
Message-ID: <244187.rc1267037173@nixpkgs.nixlore.dev>
In-Reply-To: <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267037173
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -738,6 +738,41 @@ rec {
> [...]
> +          elemAt list start;
> +    in
> +    if list == [ ] then
> +      # Calling binaryMerge as below would not satisfy its invariant
> +      { }
> +    else
> +      binaryMerge 0 (length list);
> +

You *could* factor out a binary reduce function, like fold but tree shaped, but that would add tens of thousands of function calls, so I'm not even sure.
