From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 03:28:04 +0000
Message-ID: <98014.rc489139335@nixpkgs.nixlore.dev>
In-Reply-To: <98014.patch.2cb61c2d02a9@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev> <98014.patch.2cb61c2d02a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#discussion_r489139335
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
> @@ -86,7 +87,22 @@ let
>        platforms = platforms.x86_64;
>      };
>    };
> +  extensions = stdenv.mkDerivation {
> +    name = "chromium-extensions";
> +    builder = let
> +      extpaths = strings.concatMapStringsSep "," (pkg: pkg + "/lib") enableExtensions;

Is the `/lib` path required?  If not, I think it's fine to have the extension directly under the output path without `/lib/`
