From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: support cross-compile for armv7l and aarch64
Date: Mon, 30 Jan 2023 21:45:41 +0000
Message-ID: <213609.rc1091196383@nixpkgs.nixlore.dev>
In-Reply-To: <213609.rc1091019245@nixpkgs.nixlore.dev>
References: <213609@nixpkgs.nixlore.dev> <213609.rc1091019245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213609#discussion_r1091196383
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -34,7 +37,27 @@ stdenv.mkDerivation rec {
> [...]
> +      "s390" = "s390";
> +      "mips" = "mips";
> +    };
> +  in [
> +    "PREFIX=$(out)"
> +    "ASCIIDOC=${buildPackages.asciidoc}/bin/asciidoc"
> +    "XMLTO=${buildPackages.xmlto}/bin/xmlto"
> +  ] ++ (if buildPlatform != targetPlatform then [

Sure, works for me.
