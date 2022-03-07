From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 07 Mar 2022 10:24:05 +0000
Message-ID: <156533.rc820567030@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc818931298@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc818931298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r820567030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -474,26 +488,58 @@ rec {
> [...]
> +              # attrset.foo.bar, this could mean:
> +              #  a. option `bar` is only available in `attrset.foo`
> +              #  b. option `foo.bar` is available in all `attrset.*`
> +              #  c. reject and require "<name>" as a reminder that it behaves like (b).
> +              #  d. magically combine (a) and (c).
> +              # All of the above are merely syntax sugar though.
> +              then
> +                let opt = mergeOptionDecls loc (map optionTreeToOption decls);

Done.
