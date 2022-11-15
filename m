From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.0.1 -> 4.8.3
Date: Tue, 15 Nov 2022 19:33:39 +0000
Message-ID: <198791.rc1023186737@nixpkgs.nixlore.dev>
In-Reply-To: <198791.rc1013502979@nixpkgs.nixlore.dev>
References: <198791@nixpkgs.nixlore.dev> <198791.rc1013502979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198791#discussion_r1023186737
X-GitHub-Login: SuperSandro2000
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

We could cd with wildcards into the directory. Not sure if thats better or not.
