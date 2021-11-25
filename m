From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Thu, 25 Nov 2021 19:25:41 +0000
Message-ID: <139333.rc757098254@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc756262971@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc756262971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r757098254
X-GitHub-Login: sternenseemann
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

Nope, `mkRenamedOptionModule` should mean that this only becomes a warning and is forwarded to the new place gracefully. Changelog entry is mostly for completeness' sake.
