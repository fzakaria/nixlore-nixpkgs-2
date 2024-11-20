From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Wed, 20 Nov 2024 17:13:54 +0000
Message-ID: <237540.rc1850707358@nixpkgs.nixlore.dev>
In-Reply-To: <237540@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1850707358
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lib,
> +  stdenv,
> +  coreutils,
> +  fetchFromGitHub,
> +  java,
> +  cctools,
> +}:
> +stdenv.mkDerivation rec {

rec isn't ideal for use with `stdenv.mkDerivation`. If you can adapt this to use the functional `finalAttrs` model that'd be good :slightly_smiling_face:
