From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 05:04:08 +0000
Message-ID: <98014.rc489164720@nixpkgs.nixlore.dev>
In-Reply-To: <98014.rc489139335@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev> <98014.rc489139335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#discussion_r489164720
X-GitHub-Login: ryneeverett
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

Agreed, it's an artifact of an earlier revision in which I was going to put a nix-support folder in each extension rather than have a separate chromium-extensions derivation. It was a lot simpler but didn't work because chromium ignores multiple `--load-extension` flags.
