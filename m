From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.apple_sdk_11_0.clang{12-15}Stdenv: init
Date: Sun, 26 Mar 2023 22:55:57 +0000
Message-ID: <219431.rc1148664931@nixpkgs.nixlore.dev>
In-Reply-To: <219431.patch.7a734f279523@nixpkgs.nixlore.dev>
References: <219431@nixpkgs.nixlore.dev> <219431.patch.7a734f279523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219431#discussion_r1148664931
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

This cannot be named like this. On Linux all clangXXStdenv are aliases and should fail eval. https://github.com/NixOS/nixpkgs/blob/3be70b091b5af3a3c782bae4af8837267db65bc3/pkgs/top-level/aliases.nix#L216-L226
