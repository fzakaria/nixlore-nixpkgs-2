From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ott-mode: Factor our from ott
Date: Sun, 10 Jan 2021 13:44:17 +0000
Message-ID: <108507.rc554569749@nixpkgs.nixlore.dev>
In-Reply-To: <108507.rc552601166@nixpkgs.nixlore.dev>
References: <108507@nixpkgs.nixlore.dev> <108507.rc552601166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108507#discussion_r554569749
X-GitHub-Login: SuperSandro2000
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

This is causing a rebuild anyway and the comment does not get any bigger by this. Actually my suggestion saves a line.
