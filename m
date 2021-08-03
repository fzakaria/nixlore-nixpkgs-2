From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Tue, 03 Aug 2021 15:47:25 +0000
Message-ID: <131414.rc681886253@nixpkgs.nixlore.dev>
In-Reply-To: <131414.patch.d65cee7b07f7@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev> <131414.patch.d65cee7b07f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#discussion_r681886253
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18805,8 +18805,15 @@ let
> [...]
> -    propagatedBuildInputs = [ CarpClan DBI FileShareDir Moo PackageVariant ParseRecDescent TryTiny ];
> +    propagatedBuildInputs = [ CarpClan DBI FileShareDir Moo PackageVariant ParseRecDescent TryTiny GraphViz GD ];
> +    # shebang include path too long for both Linux and Darwin
> +    postInstall = ''
> +      for file in $out/bin/*; do
> +        shortenPerlShebang $file
> +      done
> +    '';

```suggestion

    postPatch = ''
      patchShebangs script
    '';

    postInstall = lib.optionalString stdenv.isDarwin ''
      for file in $out/bin/*; do
        shortenPerlShebang $file
      done
    '';
```
