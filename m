From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Fri, 09 Sep 2022 09:57:50 +0000
Message-ID: <186697.rc966866742@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc966095272@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc966095272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r966866742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "quarto";
> +  version = "1.0.38";
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";

> Well, changing the input without changing the hash sounds like a not correctly working hash.

no, this is exactly how it should work for a fixed output derivation and why finalAttrs is not useful here and should be removed. If src should be changed people should use overrideAttrs and overwrite src there.
