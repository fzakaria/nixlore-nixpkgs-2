From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Sun, 10 Dec 2023 21:17:56 +0000
Message-ID: <213783.rc1421817919@nixpkgs.nixlore.dev>
In-Reply-To: <213783.patch.577bb277aa3c@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev> <213783.patch.577bb277aa3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#discussion_r1421817919
X-GitHub-Login: jtojnar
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

These do not need to be propagated without gtk, which would also make the dev output redundant, but I am not sure how to get rid of them without adding complexity of having to repeat them in `buildInputs`.
