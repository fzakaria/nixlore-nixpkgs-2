From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove config indiscriminately
Date: Sun, 23 Jan 2022 18:58:13 +0000
Message-ID: <156196.rc790316771@nixpkgs.nixlore.dev>
In-Reply-To: <156196.rc790217458@nixpkgs.nixlore.dev>
References: <156196@nixpkgs.nixlore.dev> <156196.rc790217458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156196#discussion_r790316771
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -203,12 +203,13 @@ let
> [...]
> -          sed -i '/^  CONFIG\["\(BASERUBY\|SHELL\|GREP\|EGREP\|MKDIR_P\|MAKEDIRS\|INSTALL\)"\]/d' $rbConfig
>          '' + opString useBaseRuby ''
>            # Prevent the baseruby from being included in the closure.
>            ${removeReferencesTo}/bin/remove-references-to \
>              -t ${baseRuby} \
>              $rbConfig $out/lib/libruby*
> +        '' + ''
> +          sed -i '/^  CONFIG\["\(BASERUBY\|SHELL\|GREP\|EGREP\|MKDIR_P\|MAKEDIRS\|INSTALL\)"\]/d' $rbConfig

Fair point, I'll group it with the part of the script already removing things from this file.
