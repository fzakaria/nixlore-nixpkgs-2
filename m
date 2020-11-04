From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 1.0.0 -> 1.0.1, reenable checks
Date: Wed, 04 Nov 2020 12:29:40 +0000
Message-ID: <102752.rc517309005@nixpkgs.nixlore.dev>
In-Reply-To: <102752.patch.3f857b887d9c@nixpkgs.nixlore.dev>
References: <102752@nixpkgs.nixlore.dev> <102752.patch.3f857b887d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102752#discussion_r517309005
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhandy/default.nix b/pkgs/development/libraries/libhandy/default.nix
> @@ -64,13 +69,10 @@ stdenv.mkDerivation rec {
> [...]
> -  # The name org.a11y.Bus was not provided by any .service files
> -  doCheck = false;
> +  doCheck = true;
>  
>    checkPhase = ''
> -    NO_AT_BRIDGE=1 \
> +    export NO_AT_BRIDGE=1 \
>      XDG_DATA_DIRS="$XDG_DATA_DIRS:${hicolor-icon-theme}/share"

Hmm, looks like missing `\`, then `export` should not be necessary.
