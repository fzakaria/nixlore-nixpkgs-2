From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Sun, 24 Oct 2021 17:43:32 +0000
Message-ID: <121345.rc735149268@nixpkgs.nixlore.dev>
In-Reply-To: <121345.rc735080331@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev> <121345.rc735080331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#discussion_r735149268
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-phone-components/default.nix b/pkgs/desktops/plasma-5/plasma-phone-components/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      --replace @KDE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
> +
> +    substituteInPlace bin/plasma-mobile.desktop.cmake \
> +      --replace @CMAKE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
> +  '';
> +
> +  cmakeFlags = [
> +    "-DNIXPKGS_MKDIR=${getBin coreutils}/bin/mkdir"

I can't exactly.

I've found these in other derivations. I *assume* there is some magic somewhere in either our `cmake` or packaging of Qt things for `cmake` that intrinsically makes binaries available through magic variables.

Sorry I can't answer :/.
