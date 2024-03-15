From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 19:25:13 +0000
Message-ID: <178717.rc1526736128@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1526374599@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1526374599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1526736128
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -625,18 +625,28 @@ rec {
> [...]
> +          let
> +            lib = import ${nixpkgs}/lib;
> +            rawAttrs = lib.importJSON ./.attrs.json;
> +            references = lib.sort lib.lessThan (map (lib.getAttr "path") rawAttrs.graph);
> +          in
> +          lib.concatStringsSep "\n" references
> +        ''} \
> +        --raw > "$out"

Addressed by parsing and sorting with jq.
