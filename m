From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonInterpreters: don't use with pkgs
Date: Sat, 15 Oct 2022 01:34:46 +0000
Message-ID: <196052.rc996234685@nixpkgs.nixlore.dev>
In-Reply-To: <196052.patch.a45996a104c1@nixpkgs.nixlore.dev>
References: <196052@nixpkgs.nixlore.dev> <196052.patch.a45996a104c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196052#discussion_r996234685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -80,7 +78,7 @@ with pkgs;
>            optionalExtensions = cond: as: if cond then as else [];
>            python2Extension = import ../../../top-level/python2-packages.nix;
>            extensions = lib.composeManyExtensions ((optionalExtensions (!self.isPy3k) [python2Extension]) ++ pkgs.pythonPackagesExtensions ++ [ overrides ]);
> -          aliases = self: super: lib.optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
> +          aliases = self: super: lib.optionalAttrs pkgs.config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);

Shouldn't that be just config as an input?
