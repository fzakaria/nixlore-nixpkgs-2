From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 21:51:25 +0000
Message-ID: <240433.rc1248307312@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248113901@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248113901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248307312
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +      inherit (prevStage) ccWrapperStdenv
> +        coreutils gnugrep;
> +
> +      cmake = super.cmakeMinimal;
> +
> +      curl = super.curlMinimal;
> +
> +      libffi = super.libffi.override { doCheck = false; };

Will do. It’s because libffi uses dejagnu, which fails to run during the bootstrap.
