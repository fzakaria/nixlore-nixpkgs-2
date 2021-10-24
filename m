From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Sun, 24 Oct 2021 08:01:09 +0000
Message-ID: <121345.rc735080331@nixpkgs.nixlore.dev>
In-Reply-To: <121345.patch.3ed0e42e0f8e@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev> <121345.patch.3ed0e42e0f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#discussion_r735080331
X-GitHub-Login: knedlsepp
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

I'm having a hard time figuring out where these nixpkgs-specific cmakeFlags are coming from. Could you give me a hint?
