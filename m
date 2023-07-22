From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Sat, 22 Jul 2023 10:34:13 +0000
Message-ID: <244633.rc1271279719@nixpkgs.nixlore.dev>
In-Reply-To: <244633.rc1271040624@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.rc1271040624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271279719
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

Also please add a comment with explanation. E.g. something like

```suggestion
  postPatch = ''
    # Install sample config files to $out/etc even though they will be loaded from /etc.
    substituteInPlace p11-kit/meson.build \
      --replace 'install_dir: prefix / p11_system_config' "install_dir: '$out/etc/pkcs11'"
  '';
```
