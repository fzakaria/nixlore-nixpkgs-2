From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.certifi: add support for system-wide cacert
Date: Fri, 21 Apr 2023 08:48:46 +0000
Message-ID: <225294.rc1173509679@nixpkgs.nixlore.dev>
In-Reply-To: <225294.patch.fae6cd0126e0@nixpkgs.nixlore.dev>
References: <225294@nixpkgs.nixlore.dev> <225294.patch.fae6cd0126e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225294#discussion_r1173509679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/certifi/default.nix b/pkgs/applications/video/kodi/addons/certifi/default.nix
> @@ -9,6 +9,22 @@ buildKodiAddon rec {
> [...]
> +  patches = [
> +    # Add support for NIX_SSL_CERT_FILE
> +    ./env.patch
> +  ];
> +
> +  postPatch = ''
> +    # Use our system-wide ca-bundle instead of the bundled one
> +    rm -v "lib/certifi/cacert.pem"

```suggestion
```
ln -f already overwrites that, also we don't want this verbose
