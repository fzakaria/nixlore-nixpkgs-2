From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: 0.29.1 -> 0.31.3
Date: Thu, 21 Jan 2021 21:47:04 +0000
Message-ID: <99303.rc562218404@nixpkgs.nixlore.dev>
In-Reply-To: <99303.rc561668384@nixpkgs.nixlore.dev>
References: <99303@nixpkgs.nixlore.dev> <99303.rc561668384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99303#discussion_r562218404
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -36,15 +54,24 @@ stdenv.mkDerivation rec {
> [...]
>    '';
> 
> +  passthru.updateScript = genericUpdater {
> +    inherit pname version;
> +    versionLister = writeShellScript "btrbk-versionLister" ''
> +      echo "# Versions for $1:" >> "$2"
> +      ${curl}/bin/curl -s https://digint.ch/btrbk/download.html | ${perl}/bin/perl -lne 'print $1 if /
> - btrbk-([0-9.]*) /'

How about https://digint.ch/download/btrbk/releases/ ?

I appreciate the intent on relying (a tiny bit) less on GH, but I think parsing HTML is prone to breakage, and it would be hard to spot.
