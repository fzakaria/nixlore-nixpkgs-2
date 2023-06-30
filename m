From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 21:55:36 +0000
Message-ID: <240433.rc1248309013@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248097403@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248097403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248309013
X-GitHub-Login: reckenrode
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

When you set the package equal to `bootstrapTools` everything in them is made available in the `PATH`. That’s normally okay, but it can sometimes break later stages. I had that happen at one point where `strip` from the bootstrap tools was getting used instead of `llvm-strip` from cctools-llvm.
