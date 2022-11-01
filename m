From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Tue, 01 Nov 2022 01:20:45 +0000
Message-ID: <196849.rc1009993634@nixpkgs.nixlore.dev>
In-Reply-To: <196849.rc1009952902@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.rc1009952902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1009993634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -35,26 +55,47 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [
>      "--enable-introspection"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

... which I think would definitely lead to massive rebuilds. But I'll push a commit and see.
