From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 19:06:51 +0000
Message-ID: <125959.rc646174187@nixpkgs.nixlore.dev>
In-Reply-To: <125959.rc646162687@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev> <125959.rc646162687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#discussion_r646174187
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

Your snippet (with tappy added) works, unfortunately the test fails. It tries to load graphene: `gi.require_version('Graphene', '1.0')`, I'm not sure how we could reference the derivation itself in it's own definition.

BTW, while trying things around I realized that this test is also skipped in the check phase (same reason, pygobject3 not available). Maybe keeping this test skipped is acceptable for the moment?
