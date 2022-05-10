From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add meta.mainProgram to many packages
Date: Tue, 10 May 2022 04:14:46 +0000
Message-ID: <172228.rc868796053@nixpkgs.nixlore.dev>
In-Reply-To: <172228.patch.04d43a5365ed@nixpkgs.nixlore.dev>
References: <172228@nixpkgs.nixlore.dev> <172228.patch.04d43a5365ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172228#discussion_r868796053
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xmlm/default.nix b/pkgs/development/ocaml-modules/xmlm/default.nix
> @@ -27,8 +27,9 @@ stdenv.mkDerivation rec {
> [...]
>      description = "An OCaml streaming codec to decode and encode the XML data format";
>      homepage = webpage;
> -    platforms = ocaml.meta.platforms or [];
> -    maintainers = [ maintainers.vbgl ];
>      license = licenses.bsd3;
> +    maintainers = [ maintainers.vbgl ];
> +    mainProgram = "xmltrip";
> +    platforms = ocaml.meta.platforms or [];

```suggestion
    platforms = ocaml.meta.platforms;
```
