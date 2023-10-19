From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbangla-keyboard: 2.0.0 -> unstable-2023-07-21; add fcitx5 support
Date: Thu, 19 Oct 2023 17:22:12 +0000
Message-ID: <258314.rc1365885477@nixpkgs.nixlore.dev>
In-Reply-To: <258314.rc1365876604@nixpkgs.nixlore.dev>
References: <258314@nixpkgs.nixlore.dev> <258314.rc1365876604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258314#discussion_r1365885477
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7041,6 +7041,8 @@ with pkgs;
>        protobuf = pkgs.protobuf3_21.overrideDerivation (_: { stdenv = clangStdenv; });
>      };
>  
> +    openbangla-keyboard = libsForQt5.callPackage ../applications/misc/openbangla-keyboard { withIbusSupport = true; };
> +

This attribute is declared in the `ibus-engines` attribute set. It is not a top level attribute (see line 7024. https://github.com/NixOS/nixpkgs/pull/258314/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R7024-R7045).
