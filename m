From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 24 Nov 2021 16:49:09 +0000
Message-ID: <139333.rc756262971@nixpkgs.nixlore.dev>
In-Reply-To: <139333.patch.14550e5bb07e@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.patch.14550e5bb07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r756262971
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -113,36 +109,27 @@ in
> [...]
> -          Whether to generate the manual page index caches using
> -          <literal>mandb(8)</literal>. This allows searching for a page or
> -          keyword using utilities like <literal>apropos(1)</literal>.
> -        '';
> -      };
> -
> -      man.manualPages = mkOption {
> -        type = types.path;

Does this mean all configs which use `man.manualPackages` will break after this change?
If so, why not leave it? There’s no sense in breaking backwards compat for users. Maybe add a warning.
