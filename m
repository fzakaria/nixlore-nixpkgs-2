From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 18:53:43 +0000
Message-ID: <149532.rc771854545@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771853008@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771853008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771854545
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -1,30 +1,53 @@
> [...]
> +
> +  docModules =
> +    let
> +      p = partition canCacheDocs (baseModules ++ extraDocModules);
> +    in
> +      {
> +        lazy = p.right;
> +        eager = p.wrong ++ optionals cfg.nixos.includeAllModules (extraModules ++ modules);

not sure. `extraModules` was included in the docs build when we started, so we just kept it.

as far as we understand `extraModules` (via NIXOS_EXTRA_MODULE_PATH) are always loaded but not included by default for performance reasons. it would be nice to include them in the cached part of the build, but like user modules they can reference arbitrary paths so that didn't work out :(
