From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ott-mode: Factor our from ott
Date: Thu, 07 Jan 2021 23:19:11 +0000
Message-ID: <108507.rc553649334@nixpkgs.nixlore.dev>
In-Reply-To: <108507.rc552601166@nixpkgs.nixlore.dev>
References: <108507@nixpkgs.nixlore.dev> <108507.rc552601166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108507#discussion_r553649334
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ott/default.nix b/pkgs/applications/science/logic/ott/default.nix
> @@ -16,7 +16,13 @@ stdenv.mkDerivation rec {
> [...]
> -  postInstall = "opaline -prefix $out";
> +  postInstall = ''
> +    opaline -prefix $out
> +  ''
> +  # There is `emacsPackages.ott-mode` for this now.
> +  + ''
> +    rm -r $out/share/emacs
> +  '';

I prefer to always avoid comments going in the derivations. It causes more rebuilds and wastes space.
