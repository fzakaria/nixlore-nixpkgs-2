From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/attrsets: add concatMapAttrs
Date: Thu, 17 Nov 2022 17:53:50 +0000
Message-ID: <201527.rc1025512869@nixpkgs.nixlore.dev>
In-Reply-To: <201527.rc1025501117@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev> <201527.rc1025501117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527#discussion_r1025512869
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -225,6 +244,23 @@ rec {
> [...]
> +
> +     Example:
> +       filterMapAttrs
> +         (name: value: if value == "a" then { ${name} = value; } else null)
> +         { x = "a"; y = "b"; }
> +       => { x = "a"; }
> +  */
> +  filterMapAttrs = f: concatMapAttrs (name: value: let nvp = f name value; in optionalAttrs (nvp != null) nvp);

that's pretty true, It made more sense when it was using lists but now its basically the same
