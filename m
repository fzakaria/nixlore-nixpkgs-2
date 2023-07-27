From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Thu, 27 Jul 2023 19:06:09 +0000
Message-ID: <244332.rc1276711744@nixpkgs.nixlore.dev>
In-Reply-To: <244332.rc1273476618@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev> <244332.rc1273476618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#discussion_r1276711744
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/packages.nix b/nixos/modules/config/fonts/packages.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +let
> +  cfg = config.fonts;
> +in
> +{
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "fonts" "enableCoreFonts" ] "Use fonts.packages = [ pkgs.corefonts ]; instead.")
> +    (lib.mkRenamedOptionModule [ "fonts" "enableDefaultFonts " ] [ "fonts" "enableDefaultPackages" ])

@linuxmobile https://github.com/NixOS/nixpkgs/pull/245380 or do you mean something else?
