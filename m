From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 11:14:16 +0000
Message-ID: <166504.rc839487851@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839487851
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
> @@ -31,9 +31,10 @@ stdenv.mkDerivation rec {
> [...]
>    dontUseCmakeBuildDir = true;
>  
> +  nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      rsync
> -    cmake lua pkg-config
> +    cmake lua
>      asciidoc libxml2 docbook_xml_dtd_45 docbook_xsl libxslt

Almost everything but lua and rsync should probably go to native.
