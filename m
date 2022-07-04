From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Mon, 04 Jul 2022 17:08:45 +0000
Message-ID: <179471.rc913156176@nixpkgs.nixlore.dev>
In-Reply-To: <179471.rc912196804@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.rc912196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r913156176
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

Oh, you're referring to the json paths.. I don't really see a way to get rid of those here. `--arg` only sets variables, the values of which would still have to be read in a filter which names which json path they should be applied to.
