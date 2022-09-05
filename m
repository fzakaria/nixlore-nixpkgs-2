From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Mon, 05 Sep 2022 07:02:51 +0000
Message-ID: <189277.rc962550251@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc960744711@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc960744711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r962550251
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/generate-certs.nix b/nixos/tests/common/systemd-journal-remote/generate-certs.nix
> @@ -0,0 +1,36 @@
> +# Minica can provide a CA key and cert, plus a key
> +# and cert for our fake CA server's Web Front End (WFE).
> +{
> +  pkgs ? import <nixpkgs> {},
> +  minica ? pkgs.minica,
> +  mkDerivation ? pkgs.stdenv.mkDerivation
> +}:

It is there just so that we know how to regenerate the certificates present in the same directory. I followed the way it's done for ACME tests: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/common/acme/server
