From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Wed, 26 Oct 2022 19:48:22 +0000
Message-ID: <191966.rc1006122105@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1006122105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -57,6 +63,12 @@ in stdenv.mkDerivation rec {
>      sourceRoot=${dirname}
>    '' else null;
>  
> +  prePatch = if hgSrc == null then null else ''
> +    rm -r src
> +    cp -r ${hgSrc}/src ./
> +    chmod -R +w ./src
> +  '';

Can we avoid this null checkery, too?

Also this fits more into postUnpack before patchPhase.
