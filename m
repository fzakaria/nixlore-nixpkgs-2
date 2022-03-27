From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 14:47:21 +0000
Message-ID: <164982.rc835918371@nixpkgs.nixlore.dev>
In-Reply-To: <164982.rc835881871@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.rc835881871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835918371
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cgreen/default.nix b/pkgs/development/libraries/cgreen/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-aQrfsiPuNrEMscZrOoONiN665KlNmnOiYj9ZIyzW304=";
>    };
>  
> +  postPatch = ''
> +    grep -rIl '/usr/bin/nm' . | xargs sed -i 's#/usr/bin/nm#nm#g'

It comes from `bintools` which is provided by `stdenv` and therefore is always present when building derivations. In addition, the `nm` that's used needs to be the one that fits with the build tools being used by the derivation that's using the `cgreen` library, and not the tools used to build `cgreen` itself, so I think it would be inappropriate to hardcode the path here.
