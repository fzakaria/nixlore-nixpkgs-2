From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 17:06:43 +0000
Message-ID: <240433.rc1248097403@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248097403
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -205,94 +214,139 @@ rec {
> [...]
> +      ccWrapperStdenv = self.stdenv;
> +
> +      coreutils = bootstrapTools;
> +      gnugrep = bootstrapTools;
> +
> +      pbzx = bootstrapTools;
> +      cpio = self.stdenv.mkDerivation {
> +        name = "bootstrap-stage0-cpio";

Do you know why other tools can be set equal to `bootstrapTools` but `cpio` requires this symlink?
