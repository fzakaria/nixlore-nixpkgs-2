From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Thu, 11 Nov 2021 04:21:57 +0000
Message-ID: <144076.rc747191146@nixpkgs.nixlore.dev>
In-Reply-To: <144076.rc746747539@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev> <144076.rc746747539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#discussion_r747191146
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/generate-dhall-directory-package.nix b/pkgs/development/interpreters/dhall/generate-dhall-directory-package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    , # Set to `true` to generate documentation for the package
> +      document ? false
> +    }:
> +    stdenv.mkDerivation {
> +      name = "dhall-directory-package.nix";
> +
> +      buildCommand = ''
> +        dhall-to-nixpkgs directory --fixed-output-derivations --file "${file}" "${src}" ${if document then "--document" else ""} > $out

I don't necessarily feel strongly about either way, but `lib.optionalString document "--document"` is actually more characters than `if document then "--document" else ""`.
