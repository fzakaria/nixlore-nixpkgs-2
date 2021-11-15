From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 17:48:23 +0000
Message-ID: <145952.rc749553386@nixpkgs.nixlore.dev>
In-Reply-To: <145952.rc749344299@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev> <145952.rc749344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#discussion_r749553386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -74,10 +74,34 @@ rec {
> [...]
> +     Example:
> +       mapAttrByPath ["a"] { a = { b = 5; }; } (x: { c = x.b - 2; })
> +       => {a = { c = 3; }; }
> +  */
> +  mapAttrByPath = attrPath: set: f:
> +    let
> +      errorMsg = "cannot find attribute `${concatStringsSep "." attrPath}`";
> +      recur = attrPath: set:

> If we want to distinguish the two cases in the error message, arguably the same should be done for `getAttrFromPath` - which is possible but requires reimplementing it.

It's ok to do one at a time if you prefer.
