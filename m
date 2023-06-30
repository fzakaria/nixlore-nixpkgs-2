From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 17:08:06 +0000
Message-ID: <240433.rc1248099184@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248099184
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -205,94 +214,139 @@ rec {
> [...]
> +        rewrite-tbd = bootstrapTools;
> +
> +        sigtool = bootstrapTools;
> +
> +        # The bootstrap only needs `getconf` from system_cmds, and it only needs to be able to
> +        # query `ARG_MAX`. Using a small value here should be fine for the initial stage 1 build.
> +        system_cmds = self.stdenv.mkDerivation {
> +          name = "system_cmds-boot";

Not important but would this be better named `bootstrap-stage0-system_cmds` for consistency?
