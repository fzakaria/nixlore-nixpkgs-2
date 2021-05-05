From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 23:58:32 +0000
Message-ID: <104712.rc626992121@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626932731@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626932731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626992121
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
> +      let parameters = {}
> +        // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };
> +      in
> +        let p = callPackage datum.expressionPath parameters;
> +        in acc // { ${datum.name} = p; };
> +    in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
> +  );

@zseri This kind of review is not helpful at best.

I have tried my best to make this expression as elegant in nix while still respecting the way I wanted to use it.
For that, I had to dig into the documentation, and bang my head at walls to try to follow advice that was given along the way (I did not know everything right off the bat).
It's fine, I was happy to do it, I learned stuff along the way, and I understand there are quality requirements for my work to match the expectations and needs of the community.

> rather easily simplified

Please enlighten us...
Sarcasm aside, the use of "easily" is unnecessary, and can be quite upsetting for those of us who do not find that "easy" (https://css-tricks.com/words-avoid-educational-writing/#10-easy).

So, unless there is something specific (and pertinent) that can be pointed out, and some kind of guidance about how to fix it: :shrug:
