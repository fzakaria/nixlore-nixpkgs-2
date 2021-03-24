From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpst: build as shared library, evolution: enable importing Outlook .pst data files
Date: Wed, 24 Mar 2021 04:03:54 +0000
Message-ID: <117424.rc600148126@nixpkgs.nixlore.dev>
In-Reply-To: <117424.rc600134590@nixpkgs.nixlore.dev>
References: <117424@nixpkgs.nixlore.dev> <117424.rc600134590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117424#discussion_r600148126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpst/default.nix b/pkgs/development/libraries/libpst/default.nix
> @@ -9,14 +19,24 @@ stdenv.mkDerivation rec {
> [...]
> +    pkg-config
> +  ];
> +
>    buildInputs = [
> -    boost libgsf bzip2
> -    xmlto gettext imagemagick doxygen
> +    bzip2
> +    doxygen

I think `imagemagick` can stay in `buildInputs` since it will be hardcoded.
