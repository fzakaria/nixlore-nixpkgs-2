From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Thu, 18 Jul 2024 14:30:06 +0000
Message-ID: <198613.rc1682953320@nixpkgs.nixlore.dev>
In-Reply-To: <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1682953320
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "verovio";
> +  version = "4.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rism-digital";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
