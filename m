From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 31 Aug 2023 21:45:50 +0000
Message-ID: <245623.rc1312318244@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1307246928@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1307246928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1312318244
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +
> +### String paths
> +
> +File sets do not support Nix store paths in strings such as `"/nix/store/...-source"`.
> +
> +Arguments:
> +- (+) Such paths are usually produced by derivations, which means `toSource` would either:
> +  - Require IFD if `builtins.path` is used as the underlying primitive

Hmm that section is only saying that IFD is disallowed in Nixpkgs, but the file set library isn't really meant to be used in Nixpkgs. I'd say let's leave this for now and wait for https://github.com/NixOS/nix/pull/7332
