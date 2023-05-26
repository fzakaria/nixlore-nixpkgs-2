From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: alias vendorSha256 to vendorHash
Date: Fri, 26 May 2023 00:35:32 +0000
Message-ID: <225371.rc1206113220@nixpkgs.nixlore.dev>
In-Reply-To: <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
References: <225371@nixpkgs.nixlore.dev> <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225371#discussion_r1206113220
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -155,14 +141,9 @@ let
> [...]
> -        outputHashAlgo = "sha256";
> -        outputHash = vendorSha256;
> -      } else {
>          outputHash = vendorHash;
> -      }) // (lib.optionalAttrs (vendorHashType == "sri" && vendorHash == "") {
> -        outputHashAlgo = "sha256";
> -      })
> +        outputHashAlgo = if args' ? vendorSha256 || vendorHash == "" then "sha256" else null;

Sorry for yet another question.

How would `vendorHash == ""` (meaning `go-modules.outputHash == ""`) be legal for a fixed-output derivation? Is that condition obsolete?
