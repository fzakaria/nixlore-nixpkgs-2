From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 07 May 2021 11:17:16 +0000
Message-ID: <104712.rc628130454@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626932731@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626932731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r628130454
X-GitHub-Login: fogti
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

best variant I could come up with: https://github.com/zseri/nixpkgs/blob/d1a99cd2e9f1188f8bb3e0b3c55dbf3d0a372cce/pkgs/tools/security/wordlists/default.nix#L1-L22
