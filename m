From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Mon, 04 Jul 2022 17:34:27 +0000
Message-ID: <179471.rc913165709@nixpkgs.nixlore.dev>
In-Reply-To: <179471.rc912196804@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.rc912196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r913165709
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -58,9 +59,121 @@ rec {
> [...]
> +              (builtins.attrNames secrets))}
> +        ${pkgs.jq}/bin/jq \
> +          <${setFile} \
> +          >${lib.escapeShellArg output} \
> +          '${lib.concatStringsSep " | "
> +               (lib.imap1
> +                  (index: name: "${name} = $ENV.secret${toString index}")
> +                  (builtins.attrNames secrets))}'

Sure, but we could just put the file path straight into the exported json we're transforming in that case - the additional json file would just add a layer of indirection. The problem is that we don't, to my knowledge, have a way to do the substitution in jq, since you can't read arbitrary raw files at runtime in filters.
