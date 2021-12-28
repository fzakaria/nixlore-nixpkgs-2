From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 03:06:04 +0000
Message-ID: <152392.rc775705671@nixpkgs.nixlore.dev>
In-Reply-To: <152392.patch.63ce7d3184bf@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev> <152392.patch.63ce7d3184bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#discussion_r775705671
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -459,7 +456,7 @@ rec {
>     */
>    matchAttrs = pattern: attrs: assert isAttrs pattern;
>      foldr and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:

`foldr and true` is just `all id` too, which would save one env per call
