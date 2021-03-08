From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 19:13:09 +0000
Message-ID: <104712.rc589679767@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589656985@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589656985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589679767
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
> +    ];
> +
> +  scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
> +    let _packageWithLinkCommandFrom = acc: datum:
> +      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
> +      let parameters = {}
> +        // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };

ok, the rest of the suggestion still applies:
* `{} //` is unnecessary
* the whole builtin mashup can be replaced by extracting out of the argument
