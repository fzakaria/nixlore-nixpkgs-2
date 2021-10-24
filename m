From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libb64: enable parallel builds
Date: Sun, 24 Oct 2021 19:43:11 +0000
Message-ID: <142770.rc735161738@nixpkgs.nixlore.dev>
In-Reply-To: <142770.rc735156831@nixpkgs.nixlore.dev>
References: <142770@nixpkgs.nixlore.dev> <142770.rc735156831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142770#discussion_r735161738
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libb64/default.nix b/pkgs/development/libraries/libb64/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-9loDftr769qnIi00MueO86kjha2EiG9pnCLogp0Iq3c=";
>    };
>  
> +  patches = [
> +    # Fix parallel build failure: https://github.com/libb64/libb64/pull/9
> +    #  make[1]: *** No rule to make target 'libb64.a', needed by 'c-example1'.  Stop.
> +    ./parallel-make.patch

Sounds good! Applied as is.
