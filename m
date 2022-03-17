From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Thu, 17 Mar 2022 05:20:58 +0000
Message-ID: <153275.rc828763565@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r828763565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -36,7 +37,12 @@ makeSetupHook {
>      # We use the wrapProgram function.
>      makeWrapper
>    ];
> -  substitutions = {
> +  substitutions = let
> +    loadersPath = (lib.strings.removeSuffix "/" gdk-pixbuf.moduleDir) + ".cache";

We might want to expose `cacheFile` in the `gdk-pixbuf.passthru`.
