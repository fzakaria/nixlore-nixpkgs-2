From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 08 Apr 2021 13:44:43 +0000
Message-ID: <115841.rc609717458@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r609717458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -57,9 +58,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config perl ];
>  
> -  buildInputs = [ python3 ]
> -    ++ lib.optionals stdenv.isLinux [ dbus polkit systemd ]
> -    ++ lib.optionals stdenv.isDarwin [ IOKit ];
> +  buildInputs = [ python3 ] ++ lib.optionals stdenv.isLinux [
> +    dbus

What happened to the polkit here? I think this could cause the build failure on aarch64 https://logs.nix.ci/?key=nixos/nixpkgs.115841&attempt_id=7fcce6a2-f07e-4c07-8e3e-7d36e6942ba6.
