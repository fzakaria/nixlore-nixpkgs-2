From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 17:03:49 +0000
Message-ID: <219421.rc1126766459@nixpkgs.nixlore.dev>
In-Reply-To: <219421.patch.842726c6dc3b@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.patch.842726c6dc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1126766459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fortify-headers/default.nix b/pkgs/development/libraries/fortify-headers/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "fortify-headers";
> +  version = "1.1alpine1";
> +
> +  # upstream only accessible via git - unusable during bootstrap, hence
> +  # extract from the alpine package
> +  src = fetchurl {
> +    url = "https://dl-cdn.alpinelinux.org/alpine/v3.17/main/x86_64/fortify-headers-1.1-r1.apk";

Shouldn't version number appear in the URL?
