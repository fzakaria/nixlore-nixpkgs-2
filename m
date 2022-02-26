From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sat, 26 Feb 2022 09:51:43 +0000
Message-ID: <161935.rc815292733@nixpkgs.nixlore.dev>
In-Reply-To: <161935.rc815291684@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev> <161935.rc815291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#discussion_r815292733
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -112,16 +115,18 @@ let
> [...]
>      # daemon, plug-ins and libfwupdplugin go to out
>      # CLI programs go to out
>      outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
> -    src = fetchurl {
> -      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -      sha256 = "sha256-hjLfacO6/Fk4fNy1F8POMaWXoJAm5E9ZB9g4RnG5+DQ=";
> +    src = fetchFromGitHub {

Also the hash is wrong. You should need to not use `nix-prefetch-url` commands – if you do, you must not forget `--unpack` flag when using fetchers based on `fetchzip`.  I would just recommend setting `hash = ""` and build and Nix will tell you the correct hash. This is the TOFU (trust on first use) method.
