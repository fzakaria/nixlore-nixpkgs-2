From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 18:36:19 +0000
Message-ID: <125959.rc646170758@nixpkgs.nixlore.dev>
In-Reply-To: <125959.rc646162687@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev> <125959.rc646162687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646170758
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs tests/gen-installed-test.py
> +    patchShebangs tests/introspection.py

Actually, it's not the only missing dependency, it also (at least) require a module called tap which I guess comes from the tappy lib.
