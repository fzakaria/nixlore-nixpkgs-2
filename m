From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: add aarch64-darwin support
Date: Fri, 14 Apr 2023 11:37:08 +0000
Message-ID: <203310.rc1166725887@nixpkgs.nixlore.dev>
In-Reply-To: <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
References: <203310@nixpkgs.nixlore.dev> <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203310#discussion_r1166725887
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -94,6 +124,14 @@ qtModule {
> [...]
>    hardeningDisable = [ "format" ];
>  
> +  patches = [
> +    # requires macOS 12+
> +    ../patches/qtwebengine-darwin-no-low-latency.patch
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # WTF???
> +    ../patches/qtwebengine-darwin-no-extensions.patch

Could this be dropped by using the hooks in #226033?
