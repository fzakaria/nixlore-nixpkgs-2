From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 13:51:46 +0000
Message-ID: <246939.rc1292313599@nixpkgs.nixlore.dev>
In-Reply-To: <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev> <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#discussion_r1292313599
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/enum.nix b/lib/tests/modules/enum.nix
> @@ -0,0 +1,28 @@
> +{ lib, ... }:
> +with lib;
> +with types;
> +{
> +  options = mapAttrs (_: type: mkOption { inherit type; }) rec {
> +    enum_string = enum [ "foo" ];
> +    enum_int = enum [ 42 ];

We normally use camel case for option names, whereas an "attrsOf" attribute might have follow any convention, so this is slightly misleading or at least unidiomatic.
