From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquosctl: init at unstable-2014-04-06
Date: Sun, 27 Feb 2022 22:49:16 +0000
Message-ID: <162086.rc815503333@nixpkgs.nixlore.dev>
In-Reply-To: <162086.rc815487925@nixpkgs.nixlore.dev>
References: <162086@nixpkgs.nixlore.dev> <162086.rc815487925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162086#discussion_r815503333
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aquosctl/default.nix b/pkgs/tools/misc/aquosctl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +let
> +  pname = "aquosctl";
> +in
> +stdenv.mkDerivation {
> +  inherit pname;
> +  version = "unstable-2014-04-06";

The vast majority of those are used in fetchers (eg https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/cl-wordle/default.nix)
```
❯ rg 'inherit pname' | wc -l
3354
❯ rg 'inherit pname' -B1 | rg fetch | wc -l
3011
```

.... but it doesnt really matter. Its just style.

(Also as a counterexample against myself)
```
❯ rg 'pname = "' | wc -l
45483
❯ rg 'pname = "' -B1 | rg rec | wc -l
16302
```
(Bad testing method? yes, but 16k is still a lot)
