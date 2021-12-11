From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sat, 11 Dec 2021 18:05:40 +0000
Message-ID: <95831.rc767178758@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc767088483@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc767088483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767178758
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,149 +64,161 @@ let
> [...]
> +
> +    buildInputs = [
> +      boost
> +      zlib
> +      openssl
> +      R
> +      qtbase
> +      qtxmlpatterns

These will be `null` for `rstudio-server`.  (It's a tiny bit fragile since if e.g. `qtbase` is ever added to the main `nixpkgs` set then it will become a true dependency here, but probably fine.)
