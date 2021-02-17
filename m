From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: ps and eps import
Date: Wed, 17 Feb 2021 21:01:16 +0000
Message-ID: <113513.rc577940138@nixpkgs.nixlore.dev>
In-Reply-To: <113513.patch.4fb94610d9ca@nixpkgs.nixlore.dev>
References: <113513@nixpkgs.nixlore.dev> <113513.patch.4fb94610d9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113513#discussion_r577940138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -128,6 +129,9 @@ stdenv.mkDerivation rec {
>      cairo
>      gtk-mac-integration
>    ];
> +  propagatedBuildInputs = [
> +    ghostscript

Propagation will not add it to `PATH`. You want a wrapper or patching the executable path in the code.
