From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Thu, 27 Jun 2024 21:33:15 +0000
Message-ID: <221608.rc1657839402@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1657839402
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -444,6 +444,105 @@ rec {
> [...]
>        [];
>  
> +  /* Recursively collect values produced by function `f` that verify a given
> +     predicate named `pred` from the set `attrs`. The recursion is stopped
> +     when the predicate is verified.
> +
> +     If `pred` verifies the given `attrs` set, the result is a list with a
> +     single element `f [ ] attrs`.

Order of recursion? Looks like it traverse the leafs first then going up? Sometimes this can be important to know.
