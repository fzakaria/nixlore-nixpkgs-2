From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 06:16:13 +0000
Message-ID: <152392.rc775742016@nixpkgs.nixlore.dev>
In-Reply-To: <152392.patch.63ce7d3184bf@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev> <152392.patch.63ce7d3184bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#discussion_r775742016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -73,9 +73,9 @@ rec {
>         getAttrFromPath ["z" "z"] x
>         => error: cannot find attribute `z.z'
>    */
> -  getAttrFromPath = attrPath: set:

Btw. I think newer nix versions now also just do one lambda if a function have two arguments: https://github.com/NixOS/nix/pull/5501
Does this affect this optimization in any way?
