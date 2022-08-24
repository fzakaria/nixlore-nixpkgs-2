From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 01:39:02 +0000
Message-ID: <188035.rc953244232@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953077245@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953077245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953244232
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +              localReplaceAttrs);
> +        in
> +        if goMod != null then commands else [ ];
> +
> +      sources = mapAttrs
> +        (goPackagePath: meta: fetchGoModule {
> +          goPackagePath = meta.replaced or goPackagePath;
> +          inherit (meta) version hash;

`meta` in this instance is not the `meta` of a derivation but just an abbreviation of "package/source metadata".
