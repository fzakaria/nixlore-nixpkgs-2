From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: fix build on darwin
Date: Thu, 10 Mar 2022 16:59:54 +0000
Message-ID: <163569.rc823946951@nixpkgs.nixlore.dev>
In-Reply-To: <163569.rc823936294@nixpkgs.nixlore.dev>
References: <163569@nixpkgs.nixlore.dev> <163569.rc823936294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163569#discussion_r823946951
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -37,14 +37,19 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      libtpms
> -    openssl libtasn1 libseccomp
> -    fuse glib json-glib
> +    openssl libtasn1
> +    glib json-glib
>      gnutls
> +    python3

anyway, that makes sense (since autoconf requires it) to move it in inputs (although it'd be better in `nativeBuildInputs`), but could we remove it from `checkInputs` then?
