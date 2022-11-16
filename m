From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Wed, 16 Nov 2022 11:28:02 +0000
Message-ID: <198791.rc1023873617@nixpkgs.nixlore.dev>
In-Reply-To: <198791.rc1013502979@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.rc1013502979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1023873617
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -133,79 +140,68 @@ in stdenv.mkDerivation rec {
> [...]
>    '' + ''
> -    # rebuild binaries, we use npm here, as yarn does not provide an alternative
> -    # that would not attempt to try to reinstall everything and break our
> -    # patching attempts
> -    npm rebuild --prefix vendor/modules/code-oss-dev --update-binary
> +
> +    # put ripgrep binary into bin, so postinstall does not try to download it
> +    find -name ripgrep -type d \

I think for now this is the most decent solution
in future I want to look into a different way of resolving the yarn packages anyway with yarn2nix or similar solutions
