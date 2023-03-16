From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:39:52 +0000
Message-ID: <221109.rc1138187943@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.187d67244037@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.187d67244037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138187943
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -265,27 +264,17 @@ in rec {
> [...]
> -      inherit system;
> -      modules =
> -        [ configuration
> -          versionModule
> -          ./maintainers/scripts/ec2/amazon-image.nix
> -        ];
> +    hydraJob ((evalSystemConfiguration {
> +      modules = makeModules system ./maintainers/scripts/ec2/amazon-image.nix {};

These and the following where actually hidden `makeModules` incantations, so I made that explicit. Sry for the extra diff... Semantics are semantics.
