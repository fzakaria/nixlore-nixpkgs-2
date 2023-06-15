From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Thu, 15 Jun 2023 12:41:38 +0000
Message-ID: <202665.rc1230951184@nixpkgs.nixlore.dev>
In-Reply-To: <202665.patch.38e58154222a@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev> <202665.patch.38e58154222a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#discussion_r1230951184
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -37,21 +47,22 @@ in stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/odin \
> +      --prefix PATH : ${lib.makeBinPath (with llvmPackages; [
> +        bintools
> +        llvm
> +        clang
> +        lld
> +      ])} \
> +      --set-default ODIN_ROOT ${src}

You should copy over the directories into `$out/share`, and set the path here to `$out/share`.

Doing it the way you do now will cause the odin binary to depend on its source, which will bloat people's nix stores
