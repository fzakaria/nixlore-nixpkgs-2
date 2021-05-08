From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Sat, 08 May 2021 05:50:17 +0000
Message-ID: <121708.rc628705628@nixpkgs.nixlore.dev>
In-Reply-To: <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r628705628
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-secret/replace-secret.nix b/pkgs/build-support/replace-secret/replace-secret.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, python3 }:
> +
> +stdenv.mkDerivation {
> +  name = "replace-secret";
> +  buildInputs = [ (python3.withPackages (p: [ p.click ]))];

Is it possible to make this package not depend on `click` perhaps?
