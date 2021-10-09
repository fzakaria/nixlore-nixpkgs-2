From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 21:39:58 +0000
Message-ID: <141050.rc725540154@nixpkgs.nixlore.dev>
In-Reply-To: <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725540154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -883,7 +883,7 @@ rec {
>                  lib.head (lib.strings.splitString "-" (baseNameOf conf.outPath));
>              paths = buildPackages.referencesByPopularity overallClosure;
>              nativeBuildInputs = [ jq ];
> -          } ''

Could you revert this whitespace change?
