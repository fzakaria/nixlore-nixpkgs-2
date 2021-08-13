From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Fri, 13 Aug 2021 15:06:01 +0000
Message-ID: <133550.rc688585038@nixpkgs.nixlore.dev>
In-Reply-To: <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r688585038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -91,16 +92,16 @@ let
> [...]
>      # daemon, plug-ins and libfwupdplugin go to out
>      # CLI programs go to out
>      outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
>      src = fetchurl {
> -      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -      sha256 = "sha256-BluwLlm6s/2H/USARQpAvDR0+X8WP/q0h8VvxA6Qftc=";
> +      url = "https://people.freedesktop.org/~hughsient/releases/${pname}-${version}.tar.xz";

We shouldn't change URLs to contain more variables then necessary. It makes it easier to compare them to upstream ones or manually visit them.
