From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Sat, 23 Sep 2023 04:19:03 +0000
Message-ID: <111525.rc1334917661@nixpkgs.nixlore.dev>
In-Reply-To: <111525.patch.1608bde4283b@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev> <111525.patch.1608bde4283b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#discussion_r1334917661
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/generic.nix b/pkgs/development/compilers/dmd/generic.nix
> @@ -209,6 +211,12 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  preFixup = ''
> +    find $out/bin -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${HOST_DMD} '{}' +

You should change `HOST_DMD` to `dmdBootstrap` here.
