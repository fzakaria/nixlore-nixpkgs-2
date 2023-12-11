From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Mon, 11 Dec 2023 10:14:31 +0000
Message-ID: <213783.rc1422244699@nixpkgs.nixlore.dev>
In-Reply-To: <213783.rc1421817919@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev> <213783.rc1421817919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#discussion_r1422244699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -75,9 +76,11 @@ stdenv.mkDerivation rec {
> [...]
> -    (if gtkVersion == "3" then gtk3 else gtk4)
> +  # Required by vte-2.91.pc.
> +  propagatedBuildInputs = lib.optionals (gtkVersion != null) [
> +    (assert (gtkVersion == "3" || gtkVersion == "4");
> +    if gtkVersion == "3" then gtk3 else gtk4)
> +  ] ++ [
>      glib
>      pango

I've just added pangop to buildInputs.
