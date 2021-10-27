From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Wed, 27 Oct 2021 00:33:23 +0000
Message-ID: <143042.rc737018119@nixpkgs.nixlore.dev>
In-Reply-To: <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737018119
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -123,8 +123,11 @@ stdenv.mkDerivation rec {
> [...]
>    # the configure phase
> -  preConfigure = lib.optionalString buildManPages ''
> -    (cd doc; ruby docgen.rb mangen)
> +  preConfigure = lib.optionalString buildManpages ''
> +    pushd .
> +    cd doc
> +    ruby docgen.rb mangen
> +    popd

```suggestion
    pushd doc
    ruby docgen.rb mangen
    popd
```
