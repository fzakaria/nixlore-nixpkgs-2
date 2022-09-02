From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:23:53 +0000
Message-ID: <188272.rc961297924@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958451776@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958451776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961297924
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/parser.nix b/pkgs/build-support/go/gomod2nix/parser.nix
> @@ -0,0 +1,141 @@
> [...]
> +  parseLines = lines: (foldl'
> +    (acc: l:
> +      let
> +        m = match "([^ )]*) *(.*)" l;
> +        directive = elemAt m 0;
> +        rest = elemAt m 1;
> +
> +        # Maintain parser state (inside parens or not)

I've littered this file with as many comments as I think make sense now.
