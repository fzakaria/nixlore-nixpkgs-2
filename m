From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 03 Jun 2023 00:55:38 +0000
Message-ID: <234651.rc1215053288@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209289748@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209289748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1215053288
X-GitHub-Login: ShamrockLee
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

Use `extendMkDerivation` and call the feature "function-based attribute recursion".
