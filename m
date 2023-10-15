From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Sun, 15 Oct 2023 20:31:21 +0000
Message-ID: <260887.rc1359945456@nixpkgs.nixlore.dev>
In-Reply-To: <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1359945456
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -97,12 +98,29 @@ stdenv.mkDerivation rec {
> [...]
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ libxml2 libxslt ];
> +  };
> +
>    preFixup = ''
>      gappsWrapperArgs+=(
> +      # documentation
> +      --prefix XDG_DATA_DIRS : ${finalAttrs.passthru.docs}/share

This should probably suffix?
