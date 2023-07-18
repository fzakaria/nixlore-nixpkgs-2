From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 18:23:09 +0000
Message-ID: <244187.rc1267151231@nixpkgs.nixlore.dev>
In-Reply-To: <244187.rc1267037173@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.rc1267037173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267151231
X-GitHub-Login: infinisil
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

Yeah let's not for now, unless the need for it comes up later.
