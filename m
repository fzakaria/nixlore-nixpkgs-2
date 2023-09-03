From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Sun, 03 Sep 2023 16:08:57 +0000
Message-ID: <250963.rc1314282492@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.9824aa47a559@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.9824aa47a559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1314282492
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
> @@ -15,8 +16,14 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +  outputs = [ "tex" ];
> +
> +  nativeBuildInputs = [
>      texlive.combined.scheme-basic
> +    # multiple-outputs.sh fails if $out is not defined
> +    (writeShellScript "force-tex-output.sh" ''
> +      out="''${tex-}"
> +    '')

This is the ugly bit: it's tricky to generate a TeX package with only output `tex`. We should offer a generic hook `texlive.forceTeXOutput`... ?
