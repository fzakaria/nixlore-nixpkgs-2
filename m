From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: fix python bindings by using full path to library
Date: Tue, 18 Jul 2023 13:37:13 +0000
Message-ID: <225715.rc1266787896@nixpkgs.nixlore.dev>
In-Reply-To: <225715.patch.a781f925136b@nixpkgs.nixlore.dev>
References: <225715@nixpkgs.nixlore.dev> <225715.patch.a781f925136b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225715#discussion_r1266787896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
> @@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ lv2 ];
>    dontAddWafCrossFlags = true;
>  
> +  preInstall = ''
> +    substituteInPlace bindings/python/lilv.py --replace liblilv-0 "$out"/lib/liblilv-0
> +  '';

We should already patch this in postPatch
