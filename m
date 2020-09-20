From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Sun, 20 Sep 2020 10:54:25 +0000
Message-ID: <98204.rc491679373@nixpkgs.nixlore.dev>
In-Reply-To: <98204.rc491677440@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.rc491677440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491679373
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, makeWrapper, jetbrains }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bluej";
> +  version = "4.2.2";
> +  src = fetchurl {
> +    url = "https://www.bluej.org/download/files/BlueJ-linux-${builtins.replaceStrings ["."] [""] version}.deb";

You might think that, but it's not actually the case. That jar is an installer, which you need to run once, input some things into a graphical application and which will then install BlueJ itself into the paths you specified in that graphical installer. (See https://bluej.org/generic-installation-instructions.html).
