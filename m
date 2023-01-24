From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 08:14:34 +0000
Message-ID: <212328.rc1084926755@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1084926755
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchcipd/default.nix b/pkgs/build-support/fetchcipd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +with lib;
> +{ name ? "source", package, version, sha256 ? fakeHash }:
> +stdenvNoCC.mkDerivation {
> +  pname = name;
> +  inherit version package;
> +  builder = ./builder.sh;
> +
> +  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

or add cacert to nativeBuildInputs

pkgs/data/misc/cacert/setup-hook.sh
