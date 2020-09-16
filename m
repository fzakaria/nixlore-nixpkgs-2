From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 03:43:15 +0000
Message-ID: <98014.rc489143140@nixpkgs.nixlore.dev>
In-Reply-To: <98014.patch.e0174219be0a@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev> <98014.patch.e0174219be0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#discussion_r489143140
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/chromium-extensions/build-chromium-extension.nix b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ...
> +  }:
> +    stdenv.mkDerivation(args // {
> +      name = namePrefix + name;
> +
> +      inherit configurePhase buildPhase preInstall postInstall;
> +
> +      installPhase = ''

This prevents an extension from entirely overriding installPhase
