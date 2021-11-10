From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Wed, 10 Nov 2021 16:12:28 +0000
Message-ID: <144076.rc746747539@nixpkgs.nixlore.dev>
In-Reply-To: <144076.patch.a1933f6a9d06@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev> <144076.patch.a1933f6a9d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#discussion_r746747539
X-GitHub-Login: SuperSandro2000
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

```suggestion
        dhall-to-nixpkgs directory --fixed-output-derivations --file "${file}" "${src}" ${lib.optionalString document "--document"} > $out
```
