From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Sat, 25 Nov 2023 23:21:51 +0000
Message-ID: <213783.rc1405259118@nixpkgs.nixlore.dev>
In-Reply-To: <213783.patch.577bb277aa3c@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev> <213783.patch.577bb277aa3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#discussion_r1405259118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -73,9 +74,10 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  propagatedBuildInputs = assert (gtkVersion == "3" || gtkVersion == "4"); [
> +  propagatedBuildInputs = assert (gtkVersion == "3" || gtkVersion == "4" || gtkVersion == null);
>      # Required by vte-2.91.pc.
> -    (if gtkVersion == "3" then gtk3 else gtk4)
> +    lib.optional (gtkVersion != null) (if gtkVersion == "3" then gtk3 else gtk4)
> +  ++ [

Maybe something like this would be cleaner:

```suggestion
  # Required by vte-2.91.pc.
  propagatedBuildInputs = lib.optionals (gtkVersion != null) [
    (assert (gtkVersion == "3" || gtkVersion == "4";
    if gtkVersion == "3" then gtk3 else gtk4)
  ] ++ [
```
