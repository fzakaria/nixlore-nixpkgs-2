From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 10 Apr 2022 02:28:09 +0000
Message-ID: <153275.rc846702989@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r846702989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -64,6 +68,29 @@ makeSetupHook {
> [...]
> +        outputs = ["lib"];
> +        builder = ''
> +          mkdir -p $lib/$(dirname ${gdk-pixbuf.cacheFile})
> +          touch $lib/${gdk-pixbuf.cacheFile}
> +        '';
> +      };
> +
> +      pixbuf-modules = basic.override {extraGdkPixbufModules = [mock-pixbuf-module];};

This should be `overrideAttrs`?
