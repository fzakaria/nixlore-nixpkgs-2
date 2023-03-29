From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add aarch64-linux support
Date: Wed, 29 Mar 2023 20:10:31 +0000
Message-ID: <223607.rc1152431501@nixpkgs.nixlore.dev>
In-Reply-To: <223607.rc1151092518@nixpkgs.nixlore.dev>
References: <223607@nixpkgs.nixlore.dev> <223607.rc1151092518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223607#discussion_r1152431501
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -14,13 +14,20 @@
> [...]
> -stdenv.mkDerivation rec {
> +let
> +  platform = if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux)
> +             then "linux-arm64"
> +             else "linux-x64";
> +  checksum = if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux)
> +             then "sha256-gcf/MJ5aNUPoH6qz0n9vjviTec1rcxB0UzF+++6bUTs="
> +             else "sha256-26mkizwkF0qPX2+0rkjep28ZuNlLGPljCvVO73t34Lk=";

Thanks for the review and the suggestions.

1. Good point about `targetPlatform` and `hostPlatform`. I fixed it.
2. Your approach with the lookup table is indeed more elegant. It comes at the cost of additional complexity, but feels like the more appropriate solution. I applied it with some slight naming tweaks.

As far as I can tell, the changes do not affect the resulting derivation so there was no need to rebuild anything on my test machine.

FYI: Changes were applied to the original commit with a force push.
