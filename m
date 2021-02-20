From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 16:27:37 +0000
Message-ID: <113774.rc579677215@nixpkgs.nixlore.dev>
In-Reply-To: <113774.r594765802@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev> <113774.r594765802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#discussion_r579677215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -47,6 +48,17 @@ rec {
> [...]
> +       x = { a = "foo"; b = "bar"; }
> +       hasAttrs ["a" "b"] x
> +       => true
> +       hasAttrs ["a" "b" "c"] x
> +       => false
> +
> +  */
> +  hasAttrs = l: e: lib.fold (a: b: a && b) true (map (a: lib.hasAttr a e) l);

There is a briefer way to write this using `lib.all`. I don't think this should be in the lib. While useful its trivial. The main issue I have with this is the name: `hasAllAttrs` seems more correct to me here.
