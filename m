From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:40:34 +0000
Message-ID: <188272.rc961305062@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958621919@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958621919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961305062
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +    concatStringsSep replaceStrings removePrefix optionalString pathExists
> +    optional concatMapStrings fetchers filterAttrs mapAttrs mapAttrsToList
> +    warnIf optionalAttrs platforms
> +    ;
> +
> +  parseGoMod = import ./parser.nix;
> +
> +  removeExpr = refs: ''remove-references-to ${concatMapStrings (ref: " -t ${ref}") refs}'';

This entire line is unused now anyway so I've removed it.
