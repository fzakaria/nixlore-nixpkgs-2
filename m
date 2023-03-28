From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.apple_sdk_11_0.clang{12-15}Stdenv: init
Date: Tue, 28 Mar 2023 19:39:17 +0000
Message-ID: <219431.rc1151076336@nixpkgs.nixlore.dev>
In-Reply-To: <219431.rc1148664931@nixpkgs.nixlore.dev>
References: <219431@nixpkgs.nixlore.dev> <219431.rc1148664931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219431#discussion_r1151076336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -56,28 +56,51 @@ let
> [...]
> +          darwinSdkVersion = "11.0";
> +        };
> +      };
> +
> +  stdenvs = {
> +    stdenv = mkStdenv stdenv;
> +  } // builtins.listToAttrs (map
> +    (v: { name = "clang${v}Stdenv"; value = mkStdenv pkgs."llvmPackages_${v}".stdenv; })

I would start researching at https://github.com/NixOS/nixpkgs/pull/115288 where the aliases where introduced
