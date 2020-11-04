From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implementation of cr16 cross-compile
Date: Wed, 04 Nov 2020 17:14:35 +0000
Message-ID: <102049.rc517502926@nixpkgs.nixlore.dev>
In-Reply-To: <102049.patch.d6d9fa7e059b@nixpkgs.nixlore.dev>
References: <102049@nixpkgs.nixlore.dev> <102049.patch.d6d9fa7e059b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102049#discussion_r517502926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/cr16/newlib.nix b/pkgs/development/misc/cr16/newlib.nix
> @@ -0,0 +1,36 @@
> [...]
> +let version = "2.0.0";
> +in
> +
> +crossLibcStdenv.mkDerivation {
> +  pname = "newlib";
> +  inherit version;
> +  src = fetchurl {
> +    url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";

This is a vanilla newlib src, so it shouldn't go in in a `cr16` directory. We might also have it already packaged?
