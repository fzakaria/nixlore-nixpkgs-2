From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:53:08 +0000
Message-ID: <234651.rc1209289748@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209289748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -312,4 +319,68 @@ rec {
> [...]
> +       })
> +
> +       # `all-packages.nix`
> +       {
> +         mkLocalDerivation = callPackage ../path/to/default.nix { };
> +       }
> +  **/
> +  extendRecursiveBuilder = baseBuilder: modifiers: impl:

Not super happy about the name. It's not the builder itself that is recursive, as a builder would be understood by users to be more than just the fixpoint that it constructs.
I think we could re-frame this as `extendMkDerivation` or `extendBuilder`. The latter assumes that all "builders" will behave like `mkDerivation`, but I'm not so sure of that.
