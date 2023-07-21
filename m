From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Fri, 21 Jul 2023 19:58:06 +0000
Message-ID: <244633.rc1271040624@nixpkgs.nixlore.dev>
In-Reply-To: <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271040624
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -25,66 +24,47 @@ stdenv.mkDerivation rec {
>      hash = "sha256-paLiRYgYshuedgDgW2nEsv4/Loq6qFyQMjfBJwqtHzw=";
>    };
>  
> -  outputs = [ "out" "bin" "dev"];
> +  postPatch = ''
> +    substituteInPlace p11-kit/meson.build \
> +      --replace 'install_dir: prefix / p11_system_config' "install_dir: '$out/etc/pkcs11'"
> +  '';

Commonly, the declarative attributes are on top and procedural like phases and hooks in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
