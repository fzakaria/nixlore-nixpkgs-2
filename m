From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu.plugins: init at 6.2.0
Date: Thu, 31 Mar 2022 00:02:29 +0000
Message-ID: <165762.rc839059092@nixpkgs.nixlore.dev>
In-Reply-To: <165762.patch.e3e468467d3f@nixpkgs.nixlore.dev>
References: <165762@nixpkgs.nixlore.dev> <165762.patch.e3e468467d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165762#discussion_r839059092
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -233,13 +235,21 @@ stdenv.mkDerivation rec {
> [...]
>      # wrap GTK Binaries
>      for f in $out/bin/qemu-system-*; do
>        wrapGApp $f
>      done
>    '';
>    preBuild = "cd build";
> +  # contrib/plugins/Makefile requires support for -soname option
> +  postBuild = lib.optionals stdenv.isLinux "make plugins";

Considering `make plugins` just runs `make` in the plugins directory, and the plugins directory says "This Makefile example is fairly independent from the main makefile", I wonder if it'd be better to skip the top-level Makefile and do `make -C plugins` here?  Also remember to pass the standard make flags variables. (From memory: `$makeFlags "${makeFlagsArray[@]}" $buildFlags "${buildFlagsArray[@]}"`, but do check.)
