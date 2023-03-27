From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsc-safenet: 10.0.37 -> 10.8.28
Date: Mon, 27 Mar 2023 17:50:28 +0000
Message-ID: <219388.rc1149603367@nixpkgs.nixlore.dev>
In-Reply-To: <219388.rc1149547288@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev> <219388.rc1149547288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388#discussion_r1149603367
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -26,13 +35,13 @@ stdenv.mkDerivation rec {
> [...]
> +    gtk3
> +    openssl_1_1
>      pcsclite
>    ];
>  
>    runtimeDependencies = [
> -    openssl
> +    openssl_1_1

(incidentally, the failure to function with OpenSSL 3.0 means that when using this from osslsigncode, one needs to link not only osslsigncode itself but also the copy of curl that osslsigncode uses for communicating with the timestamp server against OpenSSL 1.1 to ensure correct operation).
