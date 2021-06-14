From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnutls: 3.7.1 -> 3.7.2
Date: Mon, 14 Jun 2021 17:50:24 +0000
Message-ID: <126514.rc651154900@nixpkgs.nixlore.dev>
In-Reply-To: <126514.patch.ace52589b039@nixpkgs.nixlore.dev>
References: <126514@nixpkgs.nixlore.dev> <126514.patch.ace52589b039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126514#discussion_r651154900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -8,23 +8,22 @@
> [...]
> -  name = "gnutls-${version}";
> -  inherit version;
> +stdenv.mkDerivation rec {
> +  pname = "gnutls";
> +  version = "3.7.2";
>  
>    src = fetchurl {
>      url = "mirror://gnupg/gnutls/v3.7/gnutls-${version}.tar.xz";

```suggestion
    url = "mirror://gnupg/gnutls/v${lib.versions.majorMinor version}/gnutls-${version}.tar.xz";
```
