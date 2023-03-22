From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: better error for invalid option declarations
Date: Wed, 22 Mar 2023 11:24:47 +0000
Message-ID: <222516.rc1144650164@nixpkgs.nixlore.dev>
In-Reply-To: <222516.patch.8751764236e5@nixpkgs.nixlore.dev>
References: <222516@nixpkgs.nixlore.dev> <222516.patch.8751764236e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222516#discussion_r1144650164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -563,32 +565,36 @@ rec {
>            qux = [ "module.hidden=baz,value=bar" "module.hidden=fli,value=gne" ];
>          }
>        */
> -      byName = attr: f: modules:
> +      byName = isConfig: attr: f: modules:

This makes me doubt that `byName` would be a good abstraction.
Inlining `byName` will likely make the code easier to read and remove a bunch of function calls from the hot path.

Alternatively, you could use `attr == "config"` instead of introducing another lambda. That way at least performance is unaffected by this PR; not introducing a lambda and corresponding calls.
