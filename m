From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Mon, 01 Nov 2021 03:58:48 +0000
Message-ID: <121345.rc739943198@nixpkgs.nixlore.dev>
In-Reply-To: <121345.rc735080331@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev> <121345.rc735080331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#discussion_r739943198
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

Looking at the history of things, see 84ddb3da35d053e23ab05bc59f687779a1519734 where this was used at some point for `plasma-workspace`.

I assume either things changed, and it's not necessary anymore for `plasma-phone-components`, or it never was. So the answer to your questions: it's a convention used by @ttuegel to embed binary paths "neatly" into the programs.
