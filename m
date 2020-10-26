From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: backport upstream fixes
Date: Mon, 26 Oct 2020 08:55:34 +0000
Message-ID: <101382.rc511801790@nixpkgs.nixlore.dev>
In-Reply-To: <101382.patch.e0fecf442cd1@nixpkgs.nixlore.dev>
References: <101382@nixpkgs.nixlore.dev> <101382.patch.e0fecf442cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101382#discussion_r511801790
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -36,6 +35,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    ./patches/linbox-pr256-part2.patch # TODO: Remove on 1.7.0 update
> +  ];
> +
> +  postPatch = ''
> +    # Part of https://github.com/linbox-team/linbox/pull/249
> +    # TODO: Remove on 1.7.0 update

Please add an additional comment to the `version` attribute, since its less likely to be missed there when updating. That is especially important for a `sed` script, since it won't fail the build if it doesn't apply anymore.

```
  version = "1.6.3"; # TODO remove the postPatch script on update
```
