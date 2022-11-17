From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/attrsets: add concatMapAttrs
Date: Thu, 17 Nov 2022 16:53:03 +0000
Message-ID: <201527.rc1025448972@nixpkgs.nixlore.dev>
In-Reply-To: <201527.rc1025207834@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev> <201527.rc1025207834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527#discussion_r1025448972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -355,6 +372,26 @@ rec {
> [...]
> +           (nameValuePair name value)
> +           (nameValuePair (name + value) value)
> +         ])
> +         { x = "a"; y = "b"; }
> +       => { x = "a"; xa = "a"; y = "b"; yb = "b"; }
> +  */
> +  mapAttrsMulti = f: flip pipe [ (mapAttrsToList f) concatLists listToAttrs ];
> +

`bind` was just to illustrate the transformation. Might have been a bit too elaborate.
