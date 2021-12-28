From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 13:05:06 +0000
Message-ID: <152392.rc775898793@nixpkgs.nixlore.dev>
In-Reply-To: <152392.rc775742016@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev> <152392.rc775742016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#discussion_r775898793
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -73,9 +73,9 @@ rec {
>         getAttrFromPath ["z" "z"] x
>         => error: cannot find attribute `z.z'
>    */
> -  getAttrFromPath = attrPath: set:

that's purely an optimization of how calling of lambdas is done, you still have one ExprLambda per `:` and one env allocated per ExprLambda. it makes primop calls more efficient, but lambda calls still benefit slightly from this.
