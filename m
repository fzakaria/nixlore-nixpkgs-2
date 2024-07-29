From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 29 Jul 2024 08:29:10 +0000
Message-ID: <225051.rc1694814409@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1694560374@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1694560374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1694814409
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -58,34 +58,54 @@
>  assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
>  
>  let
> -  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" ];

This is because we now pass `vendorHash` as a derivation attribute, so that the `configurePhase` of the main derivation can access `finalAttrs.vendorHash` as `"$vendorHash"`.

Indeed I could keep it in `passthru`, but it complicates the imementation.

People can access `pet.vendorHash` as before.
