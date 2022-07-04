From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Mon, 04 Jul 2022 16:24:32 +0000
Message-ID: <179471.rc913137019@nixpkgs.nixlore.dev>
In-Reply-To: <179471.rc912196804@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.rc912196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r913137019
X-GitHub-Login: infinisil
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

Escaping problems come from the attribute names, because those attributes need to be escaped both for jq and shell. This means you can easily run arbitrary code from an attribute name, like this: `{ "'$(launch_nukes)'" = mkSecret "/some/path"; }`. Problems like this are avoided nicely by using `--arg` in `jq` and to try to avoid concatenating arbitrary strings in general
