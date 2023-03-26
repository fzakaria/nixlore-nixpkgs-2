From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Sun, 26 Mar 2023 23:32:26 +0000
Message-ID: <216422.rc1148673181@nixpkgs.nixlore.dev>
In-Reply-To: <216422.rc1110227734@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev> <216422.rc1110227734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#discussion_r1148673181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -20,15 +20,16 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config ];
>  
>    buildInputs = [
>      boost180
>      db62
>      libevent
>      libsodium
> +    tl-expected

It is easier if we stuff all libraries into buildInputs. Also in the future the package might change and be a single header file plus a script which then could be for the wrong architecture.
