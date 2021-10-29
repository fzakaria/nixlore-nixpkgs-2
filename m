From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:16:02 +0000
Message-ID: <142825.rc739223751@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739223751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
> @@ -0,0 +1,98 @@
> [...]
> +    HASH_FILE="''${SHA_HASH/sha256:/1220}"
> +
> +    cp ${downloadedEncodedFile} $out/${cacheDhall}/$HASH_FILE
> +
> +    echo "missing $SHA_HASH" > $out/binary.dhall
> +  '' +
> +  lib.optionalString source ''
> +    ${dhallNoHTTP}/bin/dhall decode --file ${downloadedEncodedFile} > $out/${sourceFile}

Does runCommand understand nativeBuildInputs?
